.vector source;

float() PlatProject =
{
	self.origin = self.source + self.velocity * (time - self.starttime);

	//makevectors(self.angles);
	//drawline3d (2, self.origin, self.origin + v_forward * 256, '1 0 0', 1);
	//drawline3d (2, self.origin, self.origin + v_right * 256, '0 1 0', 1);
	//drawline3d (2, self.origin, self.origin + v_up * 256, '0 0 1', 1);

	addentity(self);
	return PREDRAW_NEXT;
};

nonstatic void(float isnew) ParsePlatClass =
{
	local float ent;
	local float fl;

	fl = readlong();

	self.starttime = time;

	if (fl & SENDFLAG_ORIGIN)
	{
		self.source_x = readcoord();
		self.source_y = readcoord();
		self.source_z = readcoord();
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

	if (fl & SENDFLAG_MODELINDEX)
		setmodelindex(self, readshort());

	self.drawmask = MASK_NORMAL;	//general view.
	self.predraw = PlatProject;
};

