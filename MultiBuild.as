void main(MultiBuild::Workspace& workspace) {	
	auto project = workspace.create_project(".");
	auto properties = project.properties();

	project.name("RectangleBinPack");

	// Note: has no license file, the readme says that it is public domain
	project.license("./Readme.txt");

	properties.binary_object_kind(MultiBuild::BinaryObjectKind::eStaticLib);

	project.include_own_required_includes(true);
	project.add_required_project_include({
		"."
	});

	properties.files({
		"./*.h",
		"./*.cpp"
	});

	properties.excluded_files("./boost_binpacker.cpp");

	{
		MultiBuild::ScopedFilter _(project, "project.compiler:VisualCpp");
		properties.disable_warnings("4267");
	}
}