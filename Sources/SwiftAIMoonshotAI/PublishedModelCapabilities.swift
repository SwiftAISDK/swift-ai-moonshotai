import SwiftAIProvider

/// Endpoint metadata from the published npm model catalog. No credentials are required.
public func moonshotaiModelCapabilities(_ modelID: String) -> AIModelCapabilityDescription? {
    publishedModelCatalog.description(for: modelID)
}

// Source: @ai-sdk/moonshotai@3.0.100 published model capability lookup.
private let publishedModelCatalog = try! AIModelCapabilityCatalog(
    provider: "moonshotai",
    groupsJSON: #"""
    [
      {
        "endpoints": {
          "chat": {
            "capabilities": {
              "inputs": {
                "audio": "unknown",
                "image": true,
                "video": true
              },
              "objectGeneration": true,
              "reasoning": {
                "support": true
              },
              "sampling": {
                "logprobs": true,
                "temperature": false,
                "topP": false
              },
              "tools": {
                "required": true,
                "streaming": true,
                "usage": true
              }
            },
            "operation": "language",
            "providerOptions": {
              "logprobs": {
                "description": "Whether to return log probabilities for generated tokens.",
                "support": true
              },
              "prediction": {
                "description": "Static predicted content that can accelerate responses when much of the output is known ahead of time.",
                "support": true
              },
              "promptCacheKey": {
                "description": "Used to cache responses for similar requests to optimize cache hit rates. Typically a session or task id.",
                "support": true
              },
              "promptCacheOptions": {
                "description": "Context caching options for Kimi K3 models. `ttl` selects the cache write tier (`5m` or `1h`). Moonshot uses `5m` when omitted.",
                "support": {
                  "condition": "Kimi K3 context caching."
                }
              },
              "reasoningEffort": {
                "description": "Reasoning effort for Kimi K3.",
                "support": false
              },
              "reasoningHistory": {
                "description": "Controls preserved reasoning behavior in multi-turn conversations. `disabled` and `interleaved` are compatibility values that leave the request unchanged. `preserved` maps to `thinking.keep: 'all'` for Kimi K2.6. Kimi K2.7 and K3 preserve reasoning by default.",
                "support": {
                  "condition": "Preserved reasoning is supported by Kimi K2.6, K2.7, and K3."
                }
              },
              "safetyIdentifier": {
                "description": "A stable identifier used to help Moonshot detect users violating usage policies. Recommended to hash the username or email address.",
                "support": true
              },
              "strictJsonSchema": {
                "description": "Whether to use strict JSON schema validation for structured outputs.",
                "support": true
              },
              "thinking": {
                "description": "Controls thinking on Kimi K2.5 and K2.6. K2.7 is always enabled.",
                "support": true
              },
              "topLogprobs": {
                "description": "Number of most likely tokens to return at each token position. Setting this option automatically enables `logprobs`.",
                "support": true
              }
            }
          }
        },
        "modelIDs": [
          "kimi-k2.5"
        ]
      },
      {
        "endpoints": {
          "chat": {
            "capabilities": {
              "inputs": {
                "audio": "unknown",
                "image": true,
                "video": true
              },
              "objectGeneration": true,
              "reasoning": {
                "support": true
              },
              "sampling": {
                "logprobs": true,
                "temperature": false,
                "topP": false
              },
              "tools": {
                "required": false,
                "streaming": true,
                "usage": true
              }
            },
            "operation": "language",
            "providerOptions": {
              "logprobs": {
                "description": "Whether to return log probabilities for generated tokens.",
                "support": true
              },
              "prediction": {
                "description": "Static predicted content that can accelerate responses when much of the output is known ahead of time.",
                "support": true
              },
              "promptCacheKey": {
                "description": "Used to cache responses for similar requests to optimize cache hit rates. Typically a session or task id.",
                "support": true
              },
              "promptCacheOptions": {
                "description": "Context caching options for Kimi K3 models. `ttl` selects the cache write tier (`5m` or `1h`). Moonshot uses `5m` when omitted.",
                "support": {
                  "condition": "Kimi K3 context caching."
                }
              },
              "reasoningEffort": {
                "description": "Reasoning effort for Kimi K3.",
                "support": false
              },
              "reasoningHistory": {
                "description": "Controls preserved reasoning behavior in multi-turn conversations. `disabled` and `interleaved` are compatibility values that leave the request unchanged. `preserved` maps to `thinking.keep: 'all'` for Kimi K2.6. Kimi K2.7 and K3 preserve reasoning by default.",
                "support": {
                  "condition": "Preserved reasoning is supported by Kimi K2.6, K2.7, and K3."
                }
              },
              "safetyIdentifier": {
                "description": "A stable identifier used to help Moonshot detect users violating usage policies. Recommended to hash the username or email address.",
                "support": true
              },
              "strictJsonSchema": {
                "description": "Whether to use strict JSON schema validation for structured outputs.",
                "support": true
              },
              "thinking": {
                "description": "Controls thinking on Kimi K2.5 and K2.6. K2.7 is always enabled.",
                "support": true
              },
              "topLogprobs": {
                "description": "Number of most likely tokens to return at each token position. Setting this option automatically enables `logprobs`.",
                "support": true
              }
            }
          }
        },
        "modelIDs": [
          "kimi-k2.6",
          "kimi-k2.7-code",
          "kimi-k2.7-code-highspeed"
        ]
      },
      {
        "endpoints": {
          "chat": {
            "capabilities": {
              "inputs": {
                "audio": "unknown",
                "image": true,
                "video": true
              },
              "objectGeneration": true,
              "reasoning": {
                "efforts": [
                  "low",
                  "high",
                  "max"
                ],
                "support": true
              },
              "sampling": {
                "logprobs": true,
                "temperature": false,
                "topP": false
              },
              "tools": {
                "required": true,
                "streaming": true,
                "usage": true
              }
            },
            "operation": "language",
            "providerOptions": {
              "logprobs": {
                "description": "Whether to return log probabilities for generated tokens.",
                "support": true
              },
              "prediction": {
                "description": "Static predicted content that can accelerate responses when much of the output is known ahead of time.",
                "support": true
              },
              "promptCacheKey": {
                "description": "Used to cache responses for similar requests to optimize cache hit rates. Typically a session or task id.",
                "support": true
              },
              "promptCacheOptions": {
                "description": "Context caching options for Kimi K3 models. `ttl` selects the cache write tier (`5m` or `1h`). Moonshot uses `5m` when omitted.",
                "support": {
                  "condition": "Kimi K3 context caching."
                }
              },
              "reasoningEffort": {
                "description": "Reasoning effort for Kimi K3.",
                "support": true
              },
              "reasoningHistory": {
                "description": "Controls preserved reasoning behavior in multi-turn conversations. `disabled` and `interleaved` are compatibility values that leave the request unchanged. `preserved` maps to `thinking.keep: 'all'` for Kimi K2.6. Kimi K2.7 and K3 preserve reasoning by default.",
                "support": {
                  "condition": "Preserved reasoning is supported by Kimi K2.6, K2.7, and K3."
                }
              },
              "safetyIdentifier": {
                "description": "A stable identifier used to help Moonshot detect users violating usage policies. Recommended to hash the username or email address.",
                "support": true
              },
              "strictJsonSchema": {
                "description": "Whether to use strict JSON schema validation for structured outputs.",
                "support": true
              },
              "thinking": {
                "description": "Controls thinking on Kimi K2.5 and K2.6. K2.7 is always enabled.",
                "support": false
              },
              "topLogprobs": {
                "description": "Number of most likely tokens to return at each token position. Setting this option automatically enables `logprobs`.",
                "support": true
              }
            }
          }
        },
        "modelIDs": [
          "kimi-k3",
          "kimi-k3.1-pro",
          "kimi-k3.1-pro-highspeed"
        ]
      },
      {
        "endpoints": {
          "chat": {
            "capabilities": {
              "inputs": {
                "audio": "unknown",
                "image": false,
                "video": false
              },
              "objectGeneration": true,
              "reasoning": {
                "support": false
              },
              "sampling": {
                "logprobs": true,
                "temperature": true,
                "topP": true
              },
              "tools": {
                "required": true,
                "streaming": true,
                "usage": true
              }
            },
            "operation": "language",
            "providerOptions": {
              "logprobs": {
                "description": "Whether to return log probabilities for generated tokens.",
                "support": true
              },
              "prediction": {
                "description": "Static predicted content that can accelerate responses when much of the output is known ahead of time.",
                "support": true
              },
              "promptCacheKey": {
                "description": "Used to cache responses for similar requests to optimize cache hit rates. Typically a session or task id.",
                "support": true
              },
              "promptCacheOptions": {
                "description": "Context caching options for Kimi K3 models. `ttl` selects the cache write tier (`5m` or `1h`). Moonshot uses `5m` when omitted.",
                "support": {
                  "condition": "Kimi K3 context caching."
                }
              },
              "reasoningEffort": {
                "description": "Reasoning effort for Kimi K3.",
                "support": false
              },
              "reasoningHistory": {
                "description": "Controls preserved reasoning behavior in multi-turn conversations. `disabled` and `interleaved` are compatibility values that leave the request unchanged. `preserved` maps to `thinking.keep: 'all'` for Kimi K2.6. Kimi K2.7 and K3 preserve reasoning by default.",
                "support": {
                  "condition": "Preserved reasoning is supported by Kimi K2.6, K2.7, and K3."
                }
              },
              "safetyIdentifier": {
                "description": "A stable identifier used to help Moonshot detect users violating usage policies. Recommended to hash the username or email address.",
                "support": true
              },
              "strictJsonSchema": {
                "description": "Whether to use strict JSON schema validation for structured outputs.",
                "support": true
              },
              "thinking": {
                "description": "Controls thinking on Kimi K2.5 and K2.6. K2.7 is always enabled.",
                "support": false
              },
              "topLogprobs": {
                "description": "Number of most likely tokens to return at each token position. Setting this option automatically enables `logprobs`.",
                "support": true
              }
            }
          }
        },
        "modelIDs": [
          "moonshot-v1-128k",
          "moonshot-v1-32k",
          "moonshot-v1-8k",
          "moonshot-v1-auto"
        ]
      },
      {
        "endpoints": {
          "chat": {
            "capabilities": {
              "inputs": {
                "audio": "unknown",
                "image": true,
                "video": false
              },
              "objectGeneration": true,
              "reasoning": {
                "support": false
              },
              "sampling": {
                "logprobs": true,
                "temperature": true,
                "topP": true
              },
              "tools": {
                "required": true,
                "streaming": true,
                "usage": true
              }
            },
            "operation": "language",
            "providerOptions": {
              "logprobs": {
                "description": "Whether to return log probabilities for generated tokens.",
                "support": true
              },
              "prediction": {
                "description": "Static predicted content that can accelerate responses when much of the output is known ahead of time.",
                "support": true
              },
              "promptCacheKey": {
                "description": "Used to cache responses for similar requests to optimize cache hit rates. Typically a session or task id.",
                "support": true
              },
              "promptCacheOptions": {
                "description": "Context caching options for Kimi K3 models. `ttl` selects the cache write tier (`5m` or `1h`). Moonshot uses `5m` when omitted.",
                "support": {
                  "condition": "Kimi K3 context caching."
                }
              },
              "reasoningEffort": {
                "description": "Reasoning effort for Kimi K3.",
                "support": false
              },
              "reasoningHistory": {
                "description": "Controls preserved reasoning behavior in multi-turn conversations. `disabled` and `interleaved` are compatibility values that leave the request unchanged. `preserved` maps to `thinking.keep: 'all'` for Kimi K2.6. Kimi K2.7 and K3 preserve reasoning by default.",
                "support": {
                  "condition": "Preserved reasoning is supported by Kimi K2.6, K2.7, and K3."
                }
              },
              "safetyIdentifier": {
                "description": "A stable identifier used to help Moonshot detect users violating usage policies. Recommended to hash the username or email address.",
                "support": true
              },
              "strictJsonSchema": {
                "description": "Whether to use strict JSON schema validation for structured outputs.",
                "support": true
              },
              "thinking": {
                "description": "Controls thinking on Kimi K2.5 and K2.6. K2.7 is always enabled.",
                "support": false
              },
              "topLogprobs": {
                "description": "Number of most likely tokens to return at each token position. Setting this option automatically enables `logprobs`.",
                "support": true
              }
            }
          }
        },
        "modelIDs": [
          "moonshot-v1-128k-vision-preview",
          "moonshot-v1-32k-vision-preview",
          "moonshot-v1-8k-vision-preview"
        ]
      }
    ]
    """#
)
