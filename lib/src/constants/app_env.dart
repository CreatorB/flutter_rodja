const String appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'prod');

const bool isDevEnv = appEnv == 'dev';
const bool isProdEnv = !isDevEnv;

const String _defaultTvProdUrl = 'https://rodja.tv/live/';
const String _defaultTvDevUrl = 'https://rodja.tv/live/';

const String rodjaTvLiveUrl = String.fromEnvironment(
  'RODJA_TV_LIVE_URL',
  defaultValue: isDevEnv ? _defaultTvDevUrl : _defaultTvProdUrl,
);

const String _defaultRadioHighProdUrl =
    'https://radioislamindonesia.com/rodja.mp3';
const String _defaultRadioLowProdUrl =
    'https://radioislamindonesia.com/rodja-low.mp3';
const String _defaultIntlHighProdUrl = 'https://live2.radiorodja.com/rodja.mp3';
const String _defaultIntlLowProdUrl =
    'https://live2.radiorodja.com/rodja-low.mp3';

const String _defaultRadioHighDevUrl = _defaultRadioHighProdUrl;
const String _defaultRadioLowDevUrl = _defaultRadioLowProdUrl;
const String _defaultIntlHighDevUrl = _defaultIntlHighProdUrl;
const String _defaultIntlLowDevUrl = _defaultIntlLowProdUrl;

const String rodjaStreamHighUrl = String.fromEnvironment(
  'RODJA_STREAM_HIGH_URL',
  defaultValue: isDevEnv ? _defaultRadioHighDevUrl : _defaultRadioHighProdUrl,
);

const String rodjaStreamLowUrl = String.fromEnvironment(
  'RODJA_STREAM_LOW_URL',
  defaultValue: isDevEnv ? _defaultRadioLowDevUrl : _defaultRadioLowProdUrl,
);

const String rodjaStreamIntlHighUrl = String.fromEnvironment(
  'RODJA_STREAM_INTL_HIGH_URL',
  defaultValue: isDevEnv ? _defaultIntlHighDevUrl : _defaultIntlHighProdUrl,
);

const String rodjaStreamIntlLowUrl = String.fromEnvironment(
  'RODJA_STREAM_INTL_LOW_URL',
  defaultValue: isDevEnv ? _defaultIntlLowDevUrl : _defaultIntlLowProdUrl,
);
