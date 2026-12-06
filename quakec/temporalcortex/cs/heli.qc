float() HeliProject =
{
	//makevectors(self.angles);

	//drawline3d (2, self.origin, self.origin + v_forward * 256, '1 0 0', 1);
	//drawline3d (2, self.origin, self.origin + v_right * 256, '0 1 0', 1);
	//drawline3d (2, self.origin, self.origin + v_up * 256, '0 0 1', 1);

	return PREDRAW_AUTOADD;
};

nonstatic void(float isnew) ParseHeliClass =
{
	local float ent;
	local float fl, fr;

	fl = readlong();
	fr = readbyte();

	if (fr != self.frame || isnew)
	{
		self.frame2 = self.frame;
		self.lerptime = time;
		self.frame = fr;
	}

	if (fl & SENDFLAG_ORIGIN)
	{
		self.origin_x = readcoord();
		self.origin_y = readcoord();
		self.origin_z = readcoord();
	}
	if (fl & SENDFLAG_ANGLES)
	{
		self.angles_x = readshort()*(360/256);
		self.angles_y = readshort()*(360/256);
		self.angles_z = readshort()*(360/256);
	}
	if (fl & SENDFLAG_VELOCITY)
	{
		self.velocity_x = readshort()*(256/128);
		self.velocity_y = readshort()*(256/128);
		self.velocity_z = readshort()*(256/128);
	}
	if (fl & SENDFLAG_AVELOCITY)
	{
		self.avelocity_x = readshort()*(360/256);
		self.avelocity_y = readshort()*(360/256);
		self.avelocity_z = readshort()*(360/256);
	}

	if (fl & SENDFLAG_MODEL)
	{
		setmodel (self, readstring());
	}
	if (fl & SENDFLAG_MODELINDEX)
	{
		setmodelindex (self, readlong());
	}

	ent = readentitynum ();
	self.owner = findentity (world, entnum, ent);

	self.drawmask = MASK_NORMAL;	//general view.
	self.predraw = HeliProject;
};
