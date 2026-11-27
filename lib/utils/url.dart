import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'utils.dart';

Future<Result<void>> safeLaunchUrl({required Uri url}) async {
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
    return const Result.ok(null);
  } else {
    return Result.error(AppError('Could not launch $url'));
  }
}

Future<Result<void>> safeShareUrl({required Uri url}) async {
  try {
    await SharePlus.instance.share(ShareParams(uri: url));
    return const Result.ok(null);
  } on Exception catch (e) {
    return Result.error(AppError.fromError(e));
  }
}
