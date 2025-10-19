package com.schoolmarket.show.service;

import com.schoolmarket.show.common.JsonReturn;
import com.schoolmarket.show.model.XyzUser;

public interface LoginService {

    JsonReturn register(XyzUser user);

    XyzUser findByUsername(XyzUser user);
}
