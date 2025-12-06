local config = require("lapis.config")

config("development", {
  port = 8080,
  server = "nginx",
  code_cache = "off",
  num_workers = "1",
  {%- if use_redis %}
  redis = {
    password = "{{redis_password}}",
    host = "{{redis_host}}",
    port = "{{redis_port}}",
  },
  {%- endif %}
})

config("production", {
  port = 80,
  code_cache = "on",
  num_workers = 4,
})
