import 'package:flutter/widgets.dart';

import 'tv_web_embed_stub.dart'
    if (dart.library.html) 'tv_web_embed_web.dart'
    as impl;

Widget buildTvWebEmbed({required String url}) {
  return impl.buildTvWebEmbed(url: url);
}
