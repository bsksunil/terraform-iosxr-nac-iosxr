locals {
  device_router_bgp = flatten([
    for device in local.devices : [
      for bgp_process in try(local.device_config[device.name].router_bgp, []) : {
        key                                                      = format("%s-%s", device.name, bgp_process.as_number)
        device_name                                              = device.name
        as_number                                                = try(bgp_process.as_number, local.defaults.iosxr.configuration.router_bgp.as_number, null)
        default_information_originate                            = try(bgp_process.default_information_originate, local.defaults.iosxr.configuration.router_bgp.default_information_originate, null)
        default_metric                                           = try(bgp_process.default_metric, local.defaults.iosxr.configuration.router_bgp.default_metric, null)
        nsr                                                      = try(bgp_process.nsr, local.defaults.iosxr.configuration.router_bgp.nsr, null)
        nsr_disable                                              = try(bgp_process.nsr_disable, local.defaults.iosxr.configuration.router_bgp.nsr_disable, null)
        bgp_redistribute_internal                                = try(bgp_process.bgp_redistribute_internal, local.defaults.iosxr.configuration.router_bgp.bgp_redistribute_internal, null)
        segment_routing_srv6_locator                             = try(bgp_process.segment_routing_srv6_locator, local.defaults.iosxr.configuration.router_bgp.segment_routing_srv6_locator, null)
        segment_routing_srv6_usid_allocation_wide_local_id_block = try(bgp_process.segment_routing_srv6_usid_allocation_wide_local_id_block, local.defaults.iosxr.configuration.router_bgp.segment_routing_srv6_usid_allocation_wide_local_id_block, null)
        timers_bgp_keepalive_interval                            = try(bgp_process.timers_bgp_keepalive_interval, local.defaults.iosxr.configuration.router_bgp.timers_bgp_keepalive_interval, null)
        timers_bgp_keepalive_zero                                = try(bgp_process.timers_bgp_keepalive_zero, local.defaults.iosxr.configuration.router_bgp.timers_bgp_keepalive_zero, null)
        timers_bgp_keepalive_zero_holdtime_zero                  = try(bgp_process.timers_bgp_keepalive_zero_holdtime_zero, local.defaults.iosxr.configuration.router_bgp.timers_bgp_keepalive_zero_holdtime_zero, null)
        timers_bgp_keepalive_zero_minimum_acceptable_holdtime    = try(bgp_process.timers_bgp_keepalive_zero_minimum_acceptable_holdtime, local.defaults.iosxr.configuration.router_bgp.timers_bgp_keepalive_zero_minimum_acceptable_holdtime, null)
        timers_bgp_holdtime                                      = try(bgp_process.timers_bgp_holdtime, local.defaults.iosxr.configuration.router_bgp.timers_bgp_holdtime, null)
        timers_bgp_holdtime_minimum_acceptable_holdtime          = try(bgp_process.timers_bgp_holdtime_minimum_acceptable_holdtime, local.defaults.iosxr.configuration.router_bgp.timers_bgp_holdtime_minimum_acceptable_holdtime, null)
        bgp_router_id                                            = try(bgp_process.bgp_router_id, local.defaults.iosxr.configuration.router_bgp.bgp_router_id, null)
        bgp_graceful_restart_graceful_reset                      = try(bgp_process.bgp_graceful_restart_graceful_reset, local.defaults.iosxr.configuration.router_bgp.bgp_graceful_restart_graceful_reset, null)
        ibgp_policy_out_enforce_modifications                    = try(bgp_process.ibgp_policy_out_enforce_modifications, local.defaults.iosxr.configuration.router_bgp.ibgp_policy_out_enforce_modifications, null)
        bgp_log_neighbor_changes_detail                          = try(bgp_process.bgp_log_neighbor_changes_detail, local.defaults.iosxr.configuration.router_bgp.bgp_log_neighbor_changes_detail, null)
        bfd_minimum_interval                                     = try(bgp_process.bfd_minimum_interval, local.defaults.iosxr.configuration.router_bgp.bfd_minimum_interval, null)
        bfd_multiplier                                           = try(bgp_process.bfd_multiplier, local.defaults.iosxr.configuration.router_bgp.bfd_multiplier, null)
        nexthop_validation_color_extcomm_sr_policy               = try(bgp_process.nexthop_validation_color_extcomm_sr_policy, local.defaults.iosxr.configuration.router_bgp.nexthop_validation_color_extcomm_sr_policy, null)
        nexthop_validation_color_extcomm_disable                 = try(bgp_process.nexthop_validation_color_extcomm_disable, local.defaults.iosxr.configuration.router_bgp.nexthop_validation_color_extcomm_disable, null)
        bgp_bestpath_as_path_ignore                              = try(bgp_process.bgp_bestpath_as_path_ignore, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_as_path_ignore, null)
        bgp_bestpath_as_path_multipath_relax                     = try(bgp_process.bgp_bestpath_as_path_multipath_relax, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_as_path_multipath_relax, null)
        bgp_bestpath_cost_community_ignore                       = try(bgp_process.bgp_bestpath_cost_community_ignore, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_cost_community_ignore, null)
        bgp_bestpath_compare_routerid                            = try(bgp_process.bgp_bestpath_compare_routerid, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_compare_routerid, null)
        bgp_bestpath_aigp_ignore                                 = try(bgp_process.bgp_bestpath_aigp_ignore, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_aigp_ignore, null)
        bgp_bestpath_igp_metric_ignore                           = try(bgp_process.bgp_bestpath_igp_metric_ignore, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_igp_metric_ignore, null)
        bgp_bestpath_igp_metric_sr_policy                        = try(bgp_process.bgp_bestpath_igp_metric_sr_policy, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_igp_metric_sr_policy, null)
        bgp_bestpath_med_always                                  = try(bgp_process.bgp_bestpath_med_always, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_med_always, null)
        bgp_bestpath_med_missing_as_worst                        = try(bgp_process.bgp_bestpath_med_missing_as_worst, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_med_missing_as_worst, null)
        bgp_bestpath_origin_as_use_validity                      = try(bgp_process.bgp_bestpath_origin_as_use_validity, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_origin_as_use_validity, null)
        bgp_bestpath_origin_as_allow_invalid                     = try(bgp_process.bgp_bestpath_origin_as_allow_invalid, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_origin_as_allow_invalid, null)
        bgp_bestpath_sr_policy_force                             = try(bgp_process.bgp_bestpath_sr_policy_force, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_sr_policy_force, null)
        bgp_bestpath_sr_policy_prefer                            = try(bgp_process.bgp_bestpath_sr_policy_prefer, local.defaults.iosxr.configuration.router_bgp.bgp_bestpath_sr_policy_prefer, null)
        neighbors = try(length(bgp_process.neighbors) == 0, true) ? null : [for neighbor in bgp_process.neighbors : {
          address                                           = try(neighbor.address, null)
          remote_as                                         = try(neighbor.remote_as, null)
          description                                       = try(neighbor.description, null)
          use_neighbor_group                                = try(neighbor.use_neighbor_group, null)
          advertisement_interval_seconds                    = try(neighbor.advertisement_interval_seconds, null)
          advertisement_interval_milliseconds               = try(neighbor.advertisement_interval_milliseconds, null)
          ignore_connected_check                            = try(neighbor.ignore_connected_check, null)
          ebgp_multihop_maximum_hop_count                   = try(neighbor.ebgp_multihop_maximum_hop_count, null)
          bfd_minimum_interval                              = try(neighbor.bfd_minimum_interval, null)
          bfd_multiplier                                    = try(neighbor.bfd_multiplier, null)
          bfd_fast_detect                                   = try(neighbor.bfd_fast_detect, null)
          bfd_fast_detect_disable                           = try(neighbor.bfd_fast_detect_disable, null)
          bfd_fast_detect_strict_mode                       = try(neighbor.bfd_fast_detect_strict_mode, null)
          password                                          = try(neighbor.password, null)
          password_inheritance_disable                      = try(neighbor.password_inheritance_disable, null)
          shutdown                                          = try(neighbor.shutdown, null)
          timers_keepalive_interval                         = try(neighbor.timers_keepalive_interval, null)
          timers_keepalive_zero                             = try(neighbor.timers_keepalive_zero, null)
          timers_keepalive_zero_holdtime_zero               = try(neighbor.timers_keepalive_zero_holdtime_zero, null)
          timers_keepalive_zero_minimum_acceptable_holdtime = try(neighbor.timers_keepalive_zero_minimum_acceptable_holdtime, null)
          timers_holdtime                                   = try(neighbor.timers_holdtime, null)
          timers_holdtime_minimum_acceptable_holdtime       = try(neighbor.timers_holdtime_minimum_acceptable_holdtime, null)
          update_source                                     = try(neighbor.update_source, null)
          ttl_security                                      = try(neighbor.ttl_security, null)
          }
        ]
      }
    ]
  ])
}

resource "iosxr_router_bgp" "router_bgp" {
  for_each                                                 = { for bgp in local.device_router_bgp : bgp.key => bgp }
  device                                                   = each.value.device_name
  as_number                                                = each.value.as_number
  default_information_originate                            = each.value.default_information_originate
  default_metric                                           = each.value.default_metric
  nsr                                                      = each.value.nsr
  nsr_disable                                              = each.value.nsr_disable
  bgp_redistribute_internal                                = each.value.bgp_redistribute_internal
  segment_routing_srv6_locator                             = each.value.segment_routing_srv6_locator
  segment_routing_srv6_usid_allocation_wide_local_id_block = each.value.segment_routing_srv6_usid_allocation_wide_local_id_block
  timers_bgp_keepalive_interval                            = each.value.timers_bgp_keepalive_interval
  timers_bgp_keepalive_zero                                = each.value.timers_bgp_keepalive_zero
  timers_bgp_keepalive_zero_holdtime_zero                  = each.value.timers_bgp_keepalive_zero_holdtime_zero
  timers_bgp_keepalive_zero_minimum_acceptable_holdtime    = each.value.timers_bgp_keepalive_zero_minimum_acceptable_holdtime
  timers_bgp_holdtime                                      = each.value.timers_bgp_holdtime
  timers_bgp_holdtime_minimum_acceptable_holdtime          = each.value.timers_bgp_holdtime_minimum_acceptable_holdtime
  bgp_router_id                                            = each.value.bgp_router_id
  bgp_graceful_restart_graceful_reset                      = each.value.bgp_graceful_restart_graceful_reset
  ibgp_policy_out_enforce_modifications                    = each.value.ibgp_policy_out_enforce_modifications
  bgp_log_neighbor_changes_detail                          = each.value.bgp_log_neighbor_changes_detail
  bfd_minimum_interval                                     = each.value.bfd_minimum_interval
  bfd_multiplier                                           = each.value.bfd_multiplier
  nexthop_validation_color_extcomm_sr_policy               = each.value.nexthop_validation_color_extcomm_sr_policy
  nexthop_validation_color_extcomm_disable                 = each.value.nexthop_validation_color_extcomm_disable
  bgp_bestpath_as_path_ignore                              = each.value.bgp_bestpath_as_path_ignore
  bgp_bestpath_as_path_multipath_relax                     = each.value.bgp_bestpath_as_path_multipath_relax
  bgp_bestpath_cost_community_ignore                       = each.value.bgp_bestpath_cost_community_ignore
  bgp_bestpath_compare_routerid                            = each.value.bgp_bestpath_compare_routerid
  bgp_bestpath_aigp_ignore                                 = each.value.bgp_bestpath_aigp_ignore
  bgp_bestpath_igp_metric_ignore                           = each.value.bgp_bestpath_igp_metric_ignore
  bgp_bestpath_igp_metric_sr_policy                        = each.value.bgp_bestpath_igp_metric_sr_policy
  bgp_bestpath_med_always                                  = each.value.bgp_bestpath_med_always
  bgp_bestpath_med_missing_as_worst                        = each.value.bgp_bestpath_med_missing_as_worst
  bgp_bestpath_origin_as_use_validity                      = each.value.bgp_bestpath_origin_as_use_validity
  bgp_bestpath_origin_as_allow_invalid                     = each.value.bgp_bestpath_origin_as_allow_invalid
  bgp_bestpath_sr_policy_force                             = each.value.bgp_bestpath_sr_policy_force
  bgp_bestpath_sr_policy_prefer                            = each.value.bgp_bestpath_sr_policy_prefer
  neighbors                                                = each.value.neighbors
}
