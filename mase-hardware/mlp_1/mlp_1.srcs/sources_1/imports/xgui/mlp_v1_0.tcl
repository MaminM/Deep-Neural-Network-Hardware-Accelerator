# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "DATA_IN_0_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_IN_0_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_IN_0_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_IN_0_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_IN_0_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_IN_0_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_OUT_0_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_OUT_0_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_OUT_0_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_OUT_0_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_OUT_0_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_OUT_0_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_BIAS_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_BIAS_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_BIAS_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_BIAS_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_BIAS_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_BIAS_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_IN_0_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_IN_0_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_IN_0_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_IN_0_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_IN_0_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_IN_0_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_OUT_0_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_OUT_0_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_OUT_0_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_OUT_0_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_WEIGHT_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_WEIGHT_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_WEIGHT_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_WEIGHT_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_WEIGHT_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "fc1_WEIGHT_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_IN_0_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_IN_0_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_IN_0_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_IN_0_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_IN_0_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_IN_0_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_OUT_0_PARALLELISM_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_OUT_0_PARALLELISM_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_OUT_0_PRECISION_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_OUT_0_PRECISION_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_OUT_0_TENSOR_SIZE_DIM_0" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_DATA_OUT_0_TENSOR_SIZE_DIM_1" -parent ${Page_0}
  ipgui::add_param $IPINST -name "relu_INPLACE" -parent ${Page_0}


}

proc update_PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 { PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to update DATA_IN_0_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 { PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to validate DATA_IN_0_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 { PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to update DATA_IN_0_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 { PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to validate DATA_IN_0_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.DATA_IN_0_PRECISION_0 { PARAM_VALUE.DATA_IN_0_PRECISION_0 } {
	# Procedure called to update DATA_IN_0_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_IN_0_PRECISION_0 { PARAM_VALUE.DATA_IN_0_PRECISION_0 } {
	# Procedure called to validate DATA_IN_0_PRECISION_0
	return true
}

proc update_PARAM_VALUE.DATA_IN_0_PRECISION_1 { PARAM_VALUE.DATA_IN_0_PRECISION_1 } {
	# Procedure called to update DATA_IN_0_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_IN_0_PRECISION_1 { PARAM_VALUE.DATA_IN_0_PRECISION_1 } {
	# Procedure called to validate DATA_IN_0_PRECISION_1
	return true
}

proc update_PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update DATA_IN_0_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate DATA_IN_0_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update DATA_IN_0_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate DATA_IN_0_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 { PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to update DATA_OUT_0_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 { PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to validate DATA_OUT_0_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 { PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to update DATA_OUT_0_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 { PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to validate DATA_OUT_0_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.DATA_OUT_0_PRECISION_0 { PARAM_VALUE.DATA_OUT_0_PRECISION_0 } {
	# Procedure called to update DATA_OUT_0_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_OUT_0_PRECISION_0 { PARAM_VALUE.DATA_OUT_0_PRECISION_0 } {
	# Procedure called to validate DATA_OUT_0_PRECISION_0
	return true
}

proc update_PARAM_VALUE.DATA_OUT_0_PRECISION_1 { PARAM_VALUE.DATA_OUT_0_PRECISION_1 } {
	# Procedure called to update DATA_OUT_0_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_OUT_0_PRECISION_1 { PARAM_VALUE.DATA_OUT_0_PRECISION_1 } {
	# Procedure called to validate DATA_OUT_0_PRECISION_1
	return true
}

proc update_PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update DATA_OUT_0_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate DATA_OUT_0_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update DATA_OUT_0_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate DATA_OUT_0_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 } {
	# Procedure called to update fc1_BIAS_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 } {
	# Procedure called to validate fc1_BIAS_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 } {
	# Procedure called to update fc1_BIAS_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 } {
	# Procedure called to validate fc1_BIAS_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_BIAS_PRECISION_0 { PARAM_VALUE.fc1_BIAS_PRECISION_0 } {
	# Procedure called to update fc1_BIAS_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_BIAS_PRECISION_0 { PARAM_VALUE.fc1_BIAS_PRECISION_0 } {
	# Procedure called to validate fc1_BIAS_PRECISION_0
	return true
}

proc update_PARAM_VALUE.fc1_BIAS_PRECISION_1 { PARAM_VALUE.fc1_BIAS_PRECISION_1 } {
	# Procedure called to update fc1_BIAS_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_BIAS_PRECISION_1 { PARAM_VALUE.fc1_BIAS_PRECISION_1 } {
	# Procedure called to validate fc1_BIAS_PRECISION_1
	return true
}

proc update_PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update fc1_BIAS_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate fc1_BIAS_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update fc1_BIAS_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate fc1_BIAS_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to update fc1_DATA_IN_0_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to validate fc1_DATA_IN_0_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to update fc1_DATA_IN_0_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to validate fc1_DATA_IN_0_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 { PARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 } {
	# Procedure called to update fc1_DATA_IN_0_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 { PARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 } {
	# Procedure called to validate fc1_DATA_IN_0_PRECISION_0
	return true
}

proc update_PARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 { PARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 } {
	# Procedure called to update fc1_DATA_IN_0_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 { PARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 } {
	# Procedure called to validate fc1_DATA_IN_0_PRECISION_1
	return true
}

proc update_PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate fc1_DATA_IN_0_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate fc1_DATA_IN_0_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to update fc1_DATA_OUT_0_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to validate fc1_DATA_OUT_0_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to update fc1_DATA_OUT_0_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to validate fc1_DATA_OUT_0_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 { PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 } {
	# Procedure called to update fc1_DATA_OUT_0_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 { PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 } {
	# Procedure called to validate fc1_DATA_OUT_0_PRECISION_0
	return true
}

proc update_PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 { PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 } {
	# Procedure called to update fc1_DATA_OUT_0_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 { PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 } {
	# Procedure called to validate fc1_DATA_OUT_0_PRECISION_1
	return true
}

proc update_PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 } {
	# Procedure called to update fc1_WEIGHT_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 { PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 } {
	# Procedure called to validate fc1_WEIGHT_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 } {
	# Procedure called to update fc1_WEIGHT_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 { PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 } {
	# Procedure called to validate fc1_WEIGHT_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.fc1_WEIGHT_PRECISION_0 { PARAM_VALUE.fc1_WEIGHT_PRECISION_0 } {
	# Procedure called to update fc1_WEIGHT_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_WEIGHT_PRECISION_0 { PARAM_VALUE.fc1_WEIGHT_PRECISION_0 } {
	# Procedure called to validate fc1_WEIGHT_PRECISION_0
	return true
}

proc update_PARAM_VALUE.fc1_WEIGHT_PRECISION_1 { PARAM_VALUE.fc1_WEIGHT_PRECISION_1 } {
	# Procedure called to update fc1_WEIGHT_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_WEIGHT_PRECISION_1 { PARAM_VALUE.fc1_WEIGHT_PRECISION_1 } {
	# Procedure called to validate fc1_WEIGHT_PRECISION_1
	return true
}

proc update_PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update fc1_WEIGHT_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 { PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate fc1_WEIGHT_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update fc1_WEIGHT_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 { PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate fc1_WEIGHT_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 { PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to update relu_DATA_IN_0_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 { PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to validate relu_DATA_IN_0_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 { PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to update relu_DATA_IN_0_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 { PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to validate relu_DATA_IN_0_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.relu_DATA_IN_0_PRECISION_0 { PARAM_VALUE.relu_DATA_IN_0_PRECISION_0 } {
	# Procedure called to update relu_DATA_IN_0_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_IN_0_PRECISION_0 { PARAM_VALUE.relu_DATA_IN_0_PRECISION_0 } {
	# Procedure called to validate relu_DATA_IN_0_PRECISION_0
	return true
}

proc update_PARAM_VALUE.relu_DATA_IN_0_PRECISION_1 { PARAM_VALUE.relu_DATA_IN_0_PRECISION_1 } {
	# Procedure called to update relu_DATA_IN_0_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_IN_0_PRECISION_1 { PARAM_VALUE.relu_DATA_IN_0_PRECISION_1 } {
	# Procedure called to validate relu_DATA_IN_0_PRECISION_1
	return true
}

proc update_PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update relu_DATA_IN_0_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate relu_DATA_IN_0_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update relu_DATA_IN_0_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate relu_DATA_IN_0_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 { PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to update relu_DATA_OUT_0_PARALLELISM_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 { PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to validate relu_DATA_OUT_0_PARALLELISM_DIM_0
	return true
}

proc update_PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 { PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to update relu_DATA_OUT_0_PARALLELISM_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 { PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to validate relu_DATA_OUT_0_PARALLELISM_DIM_1
	return true
}

proc update_PARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 { PARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 } {
	# Procedure called to update relu_DATA_OUT_0_PRECISION_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 { PARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 } {
	# Procedure called to validate relu_DATA_OUT_0_PRECISION_0
	return true
}

proc update_PARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 { PARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 } {
	# Procedure called to update relu_DATA_OUT_0_PRECISION_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 { PARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 } {
	# Procedure called to validate relu_DATA_OUT_0_PRECISION_1
	return true
}

proc update_PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to update relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 { PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to validate relu_DATA_OUT_0_TENSOR_SIZE_DIM_0
	return true
}

proc update_PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to update relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 { PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to validate relu_DATA_OUT_0_TENSOR_SIZE_DIM_1
	return true
}

proc update_PARAM_VALUE.relu_INPLACE { PARAM_VALUE.relu_INPLACE } {
	# Procedure called to update relu_INPLACE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.relu_INPLACE { PARAM_VALUE.relu_INPLACE } {
	# Procedure called to validate relu_INPLACE
	return true
}


proc update_MODELPARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 { MODELPARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 PARAM_VALUE.fc1_DATA_IN_0_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_IN_0_PRECISION_0}] ${MODELPARAM_VALUE.fc1_DATA_IN_0_PRECISION_0}
}

proc update_MODELPARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 { MODELPARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 PARAM_VALUE.fc1_DATA_IN_0_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_IN_0_PRECISION_1}] ${MODELPARAM_VALUE.fc1_DATA_IN_0_PRECISION_1}
}

proc update_MODELPARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 { MODELPARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.fc1_DATA_IN_0_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 { MODELPARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.fc1_DATA_IN_0_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_WEIGHT_PRECISION_0 { MODELPARAM_VALUE.fc1_WEIGHT_PRECISION_0 PARAM_VALUE.fc1_WEIGHT_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_WEIGHT_PRECISION_0}] ${MODELPARAM_VALUE.fc1_WEIGHT_PRECISION_0}
}

proc update_MODELPARAM_VALUE.fc1_WEIGHT_PRECISION_1 { MODELPARAM_VALUE.fc1_WEIGHT_PRECISION_1 PARAM_VALUE.fc1_WEIGHT_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_WEIGHT_PRECISION_1}] ${MODELPARAM_VALUE.fc1_WEIGHT_PRECISION_1}
}

proc update_MODELPARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 { MODELPARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.fc1_WEIGHT_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 { MODELPARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.fc1_WEIGHT_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_BIAS_PRECISION_0 { MODELPARAM_VALUE.fc1_BIAS_PRECISION_0 PARAM_VALUE.fc1_BIAS_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_BIAS_PRECISION_0}] ${MODELPARAM_VALUE.fc1_BIAS_PRECISION_0}
}

proc update_MODELPARAM_VALUE.fc1_BIAS_PRECISION_1 { MODELPARAM_VALUE.fc1_BIAS_PRECISION_1 PARAM_VALUE.fc1_BIAS_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_BIAS_PRECISION_1}] ${MODELPARAM_VALUE.fc1_BIAS_PRECISION_1}
}

proc update_MODELPARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 { MODELPARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.fc1_BIAS_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 { MODELPARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.fc1_BIAS_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 { MODELPARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0}] ${MODELPARAM_VALUE.fc1_DATA_OUT_0_PRECISION_0}
}

proc update_MODELPARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 { MODELPARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1}] ${MODELPARAM_VALUE.fc1_DATA_OUT_0_PRECISION_1}
}

proc update_MODELPARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 { MODELPARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 { MODELPARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.fc1_DATA_OUT_0_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.relu_DATA_IN_0_PRECISION_0 { MODELPARAM_VALUE.relu_DATA_IN_0_PRECISION_0 PARAM_VALUE.relu_DATA_IN_0_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_IN_0_PRECISION_0}] ${MODELPARAM_VALUE.relu_DATA_IN_0_PRECISION_0}
}

proc update_MODELPARAM_VALUE.relu_DATA_IN_0_PRECISION_1 { MODELPARAM_VALUE.relu_DATA_IN_0_PRECISION_1 PARAM_VALUE.relu_DATA_IN_0_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_IN_0_PRECISION_1}] ${MODELPARAM_VALUE.relu_DATA_IN_0_PRECISION_1}
}

proc update_MODELPARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 { MODELPARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.relu_DATA_IN_0_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 { MODELPARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.relu_DATA_IN_0_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.relu_INPLACE { MODELPARAM_VALUE.relu_INPLACE PARAM_VALUE.relu_INPLACE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_INPLACE}] ${MODELPARAM_VALUE.relu_INPLACE}
}

proc update_MODELPARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 { MODELPARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 PARAM_VALUE.relu_DATA_OUT_0_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_OUT_0_PRECISION_0}] ${MODELPARAM_VALUE.relu_DATA_OUT_0_PRECISION_0}
}

proc update_MODELPARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 { MODELPARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 PARAM_VALUE.relu_DATA_OUT_0_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_OUT_0_PRECISION_1}] ${MODELPARAM_VALUE.relu_DATA_OUT_0_PRECISION_1}
}

proc update_MODELPARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 { MODELPARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.relu_DATA_OUT_0_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 { MODELPARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.relu_DATA_OUT_0_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.DATA_IN_0_PRECISION_0 { MODELPARAM_VALUE.DATA_IN_0_PRECISION_0 PARAM_VALUE.DATA_IN_0_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_IN_0_PRECISION_0}] ${MODELPARAM_VALUE.DATA_IN_0_PRECISION_0}
}

proc update_MODELPARAM_VALUE.DATA_IN_0_PRECISION_1 { MODELPARAM_VALUE.DATA_IN_0_PRECISION_1 PARAM_VALUE.DATA_IN_0_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_IN_0_PRECISION_1}] ${MODELPARAM_VALUE.DATA_IN_0_PRECISION_1}
}

proc update_MODELPARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 { MODELPARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.DATA_IN_0_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 { MODELPARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.DATA_IN_0_PARALLELISM_DIM_1}
}

proc update_MODELPARAM_VALUE.DATA_OUT_0_PRECISION_0 { MODELPARAM_VALUE.DATA_OUT_0_PRECISION_0 PARAM_VALUE.DATA_OUT_0_PRECISION_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_OUT_0_PRECISION_0}] ${MODELPARAM_VALUE.DATA_OUT_0_PRECISION_0}
}

proc update_MODELPARAM_VALUE.DATA_OUT_0_PRECISION_1 { MODELPARAM_VALUE.DATA_OUT_0_PRECISION_1 PARAM_VALUE.DATA_OUT_0_PRECISION_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_OUT_0_PRECISION_1}] ${MODELPARAM_VALUE.DATA_OUT_0_PRECISION_1}
}

proc update_MODELPARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 { MODELPARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0}] ${MODELPARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_0}
}

proc update_MODELPARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 { MODELPARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0}] ${MODELPARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_0}
}

proc update_MODELPARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 { MODELPARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1}] ${MODELPARAM_VALUE.DATA_OUT_0_TENSOR_SIZE_DIM_1}
}

proc update_MODELPARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 { MODELPARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1 } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1}] ${MODELPARAM_VALUE.DATA_OUT_0_PARALLELISM_DIM_1}
}

