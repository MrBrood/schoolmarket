package com.schoolmarket.xyzshow.service;

import com.schoolmarket.xyzshow.common.JsonReturn;
import com.schoolmarket.xyzshow.model.XyzUser;

public interface LoginService {

    JsonReturn register(XyzUser user);

    XyzUser findByUsername(XyzUser user);
}
