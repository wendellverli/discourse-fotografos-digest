# frozen_string_literal: true

# name: discourse-fotografos-digest
# about: Substitui o e-mail de resumo (digest) semanal do Discourse pelo layout v4 do Fotógrafos Online, com o card do FotoZoom.
# version: 1.0.0
# authors: Fotógrafos Online
# url: https://forum.fotografos.online

after_initialize do
  # Prepend so this plugin's user_notifications/digest.html.erb is found before
  # Discourse core's template. All other mailer templates fall through to core.
  UserNotifications.prepend_view_path(File.expand_path("../app/views", __FILE__))
end
