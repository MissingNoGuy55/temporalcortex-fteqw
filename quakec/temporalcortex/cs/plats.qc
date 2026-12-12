.vector source;

float() PlatProject =
{
	self.origin = self.source + self.velocity * (time - self.starttime);
	self.starttime = time;

	return PREDRAW_AUTOADD;
};

nonstatic void(float isnew) ParsePlatClass =
{
	local float ent;
	local float fl;
	local float nopitch;

	fl = readlong();
	nopitch = readbyte();

	if (fl & SENDFLAG_ORIGIN)
	{
		self.source_x = readcoord();
		self.source_y = readcoord();
		self.source_z = readcoord();
	}
	if (fl & SENDFLAG_ANGLES)
	{
		if (!nopitch)
			self.angles_x = readchar()*(360/128);
		self.angles_y = readchar()*(360/128);
		self.angles_z = readchar()*(360/128);
	}
	if (fl & SENDFLAG_VELOCITY)
	{
		self.velocity_x = readchar()*(65535/128);
		self.velocity_y = readchar()*(65535/128);
		self.velocity_z = readchar()*(65535/128);
	}

	if (fl & SENDFLAG_MODELINDEX)
		setmodelindex(self, readshort());

	dprint("self.velocity: ", vtos(self.velocity), "\n");

	self.drawmask = MASK_NORMAL;	//general view.
	self.predraw = PlatProject;
};

