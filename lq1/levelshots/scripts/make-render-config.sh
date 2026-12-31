echo alias wait-multi '"wait;wait;wait;wait"' > render-levelshots.cfg
echo vid_unlock >> render-levelshots.cfg
echo cl_screenshotname levelshots/%map% >> render-levelshots.cfg
echo crosshair 0 >> render-levelshots.cfg
echo contrast 1 >> render-levelshots.cfg
echo nomonsters 1 >> render-levelshots.cfg
echo gamma 1 >> render-levelshots.cfg
echo fov 80 >> render-levelshots.cfg
echo sensitivity 0 >> render-levelshots.cfg
echo viewsize 200 >> render-levelshots.cfg
echo r_waterwarp 0 >> render-levelshots.cfg
echo gl_cshiftpercent 0 >> render-levelshots.cfg
echo scr_conspeed 0 >> render-levelshots.cfg
echo gl_texture_anisotropy 16 >> render-levelshots.cfg
echo gl_texturemode GL_NEAREST_MIPMAP_LINEAR >> render-levelshots.cfg
echo vid_fsaa 8 >> render-levelshots.cfg
echo vid_fsaamode 1 >> render-levelshots.cfg
echo vid_borderless 0 >> render-levelshots.cfg
echo vid_desktopfullscreen 0 >> render-levelshots.cfg
echo vid_width 1600 >> render-levelshots.cfg
echo vid_height 1200 >> render-levelshots.cfg
echo vid_refreshrate 120 >> render-levelshots.cfg
echo vid_restart >> render-levelshots.cfg

cat ./output/levels.txt >> render-levelshots.cfg

echo cl_screenshotname screenshots/%map%_%date%_%time% >> render-levelshots.cfg
echo scr_conspeed 2000 >> render-levelshots.cfg
echo gl_cshiftpercent 100 >> render-levelshots.cfg
echo r_waterwarp 0.2 >> render-levelshots.cfg
echo viewsize 100 >> render-levelshots.cfg
echo sensitivity 3 >> render-levelshots.cfg
echo cl_confirmquit 0 >> render-levelshots.cfg
echo quit >> render-levelshots.cfg

echo made render-levelshots.cfg
