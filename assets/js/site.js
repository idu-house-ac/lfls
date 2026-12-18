/* Like Father, Like Sons: page behaviour. No dependencies. */
(function () {
  'use strict';

  var doc = document;
  var root = doc.documentElement;
  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
  var hasIO = 'IntersectionObserver' in window;

  /* Analytics: sends to Plausible or GA4, whichever snippet is installed in
     <head>. Events: trailer_play, donate_click, investor_request. */
  function track(name, props) {
    props = props || {};
    try {
      if (typeof window.plausible === 'function') {
        window.plausible(name, { props: props });
      } else if (typeof window.gtag === 'function') {
        window.gtag('event', name, props);
      }
    } catch (e) { /* never let analytics break the page */ }
  }

  /* Header: solid charcoal once the visitor scrolls. */
  var header = doc.querySelector('[data-header]');
  if (header) {
    var onScroll = function () { header.classList.toggle('is-scrolled', window.scrollY > 24); };
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
  }

  /* Hero loop: silent, plays only when motion is allowed and the hero is on
     screen. With reduced motion (or Save-Data) the poster still stays. */
  var video = doc.querySelector('[data-hero-video]');
  if (video) {
    var saveData = navigator.connection && navigator.connection.saveData;
    var heroVisible = true;
    var canPlay = function () { return !reduceMotion.matches && !saveData && heroVisible; };
    var play = function () {
      if (!canPlay()) return;
      video.muted = true;
      var p = video.play();
      if (p && p.then) {
        p.then(function () { video.classList.add('is-playing'); }).catch(function () {});
      } else {
        video.classList.add('is-playing');
      }
    };
    var pause = function () { if (!video.paused) video.pause(); };

    if (hasIO) {
      new IntersectionObserver(function (entries) {
        heroVisible = entries[0].isIntersecting;
        if (heroVisible) play(); else pause();
      }, { threshold: 0.05 }).observe(video);
    } else {
      play();
    }
    var onMotionChange = function () {
      if (reduceMotion.matches) { pause(); video.classList.remove('is-playing'); } else { play(); }
    };
    if (reduceMotion.addEventListener) reduceMotion.addEventListener('change', onMotionChange);
  }

  /* Trailer: poster first, YouTube player loads only on click. */
  var trailer = doc.querySelector('[data-trailer]');
  var youtubeId = trailer ? (trailer.getAttribute('data-youtube-id') || '').trim() : '';
  var playButton = trailer ? trailer.querySelector('.trailer-play') : null;

  function playTrailer(source) {
    if (!youtubeId || trailer.classList.contains('is-playing')) return;
    var iframe = doc.createElement('iframe');
    iframe.src = 'https://www.youtube-nocookie.com/embed/' + encodeURIComponent(youtubeId) +
      '?autoplay=1&rel=0&playsinline=1';
    iframe.title = 'Like Father: trailer';
    iframe.allow = 'autoplay; encrypted-media; picture-in-picture; fullscreen';
    iframe.allowFullscreen = true;
    iframe.referrerPolicy = 'strict-origin-when-cross-origin';
    trailer.appendChild(iframe);
    trailer.classList.add('is-playing');
    track('trailer_play', { source: source });
  }

  if (youtubeId && playButton) {
    playButton.hidden = false;
    playButton.addEventListener('click', function () { playTrailer('player'); });
  }

  /* "Watch the trailer" in the hero: go to the player and start it. */
  var heroTrailerLink = doc.querySelector('[data-play-trailer]');
  if (heroTrailerLink && trailer && youtubeId) {
    heroTrailerLink.addEventListener('click', function (event) {
      event.preventDefault();
      trailer.scrollIntoView({ behavior: reduceMotion.matches ? 'auto' : 'smooth', block: 'center' });
      playTrailer('hero');
    });
  }

  /* Donate clicks, tagged with where on the page they came from. */
  doc.addEventListener('click', function (event) {
    var link = event.target.closest ? event.target.closest('[data-donate]') : null;
    if (link) track('donate_click', { location: link.getAttribute('data-donate') });
  });

  /* Invest form. With a real form service in action="", the browser submits
     normally. With the mailto fallback, compose a readable email instead. */
  var form = doc.querySelector('[data-invest-form]');
  if (form) {
    var status = form.querySelector('[data-form-status]');
    form.addEventListener('submit', function (event) {
      track('investor_request');
      var action = form.getAttribute('action') || '';
      if (action.indexOf('mailto:') !== 0) return;

      event.preventDefault();
      var data = new FormData(form);
      var org = (data.get('organization') || '').toString().trim();
      var body = [
        'Name: ' + data.get('name'),
        'Email: ' + data.get('email'),
        'Organization: ' + (org || '(none given)'),
        '',
        'Please send the deck, the budget, and a private screening link for Like Father.'
      ].join('\n');
      var to = action.slice('mailto:'.length).split('?')[0];
      window.location.href = 'mailto:' + to +
        '?subject=' + encodeURIComponent('Investor access request: Like Father, Like Sons') +
        '&body=' + encodeURIComponent(body);
      if (status) {
        status.textContent = 'Your email app should open with the request filled in. If it does not, write to ' + to + '.';
      }
    });
  }

  /* Mobile sticky donate bar: hide it while the Leg One section is on screen. */
  var sticky = doc.querySelector('[data-sticky-donate]');
  var donateSection = doc.getElementById('donate');
  if (sticky && donateSection && hasIO) {
    new IntersectionObserver(function (entries) {
      sticky.classList.toggle('is-hidden', entries[0].isIntersecting);
    }, { threshold: 0.15 }).observe(donateSection);
  }

  /* Sections fade up slightly as they enter. Off with reduced motion. */
  if (hasIO && !reduceMotion.matches) {
    var items = doc.querySelectorAll('.reveal');
    root.classList.add('has-reveal');
    var revealer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-in');
          revealer.unobserve(entry.target);
        }
      });
    }, { rootMargin: '0px 0px -6% 0px' });
    items.forEach(function (el) { revealer.observe(el); });
  }
})();
