# Grafana, sending nothing off the machine (K1-R1): no usage report, no update check for
# it or its plugins, no news feed, no avatars, no feedback links, no snapshot published
# outside, no plugin installed from grafana.com at start, no sign-up and no anonymous
# access. Each is a setting of Grafana's own, set in its environment; no file of
# Grafana's is changed.

FROM grafana/grafana:13.4.0@sha256:0dcf4655bb133fe9f477dadc16c89b28d3da234b4598221ea693c391ac0d68b2
ENV GF_ANALYTICS_REPORTING_ENABLED=false \
    GF_ANALYTICS_CHECK_FOR_UPDATES=false \
    GF_ANALYTICS_CHECK_FOR_PLUGIN_UPDATES=false \
    GF_ANALYTICS_FEEDBACK_LINKS_ENABLED=false \
    GF_NEWS_NEWS_FEED_ENABLED=false \
    GF_PLUGINS_PREINSTALL_DISABLED=true \
    GF_SECURITY_DISABLE_GRAVATAR=true \
    GF_SNAPSHOTS_EXTERNAL_ENABLED=false \
    GF_USERS_ALLOW_SIGN_UP=false \
    GF_AUTH_ANONYMOUS_ENABLED=false
USER 472:0
