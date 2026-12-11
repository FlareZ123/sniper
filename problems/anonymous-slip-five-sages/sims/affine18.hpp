// Global exact affine consistency over F_2 and F_3 for the two histogram
// count coordinates. 200 variables: indicators of colors 0 and 1 at each view.
// The last coordinate stores a constant term.
struct LinRow {
 array<uint64_t,4> a{},b{}; // bitplanes for coefficients 1 and 2
 int get(int i)const{return ((a[i>>6]>>(i&63))&1)+2*((b[i>>6]>>(i&63))&1);}
 void set(int i,int v){uint64_t m=1ull<<(i&63);a[i>>6]&=~m;b[i>>6]&=~m;if(v==1)a[i>>6]|=m;else if(v==2)b[i>>6]|=m;}
 bool any()const{return a[0]|a[1]|a[2]|a[3]|b[0]|b[1]|b[2]|b[3];}
 int first()const{for(int j=0;j<4;j++){uint64_t z=a[j]|b[j];if(z)return 64*j+__builtin_ctzll(z);}return 256;}
 void neg(int p){if(p==3)swap(a,b);}
 void add(const LinRow&r,int p){if(p==2){for(int j=0;j<4;j++)a[j]^=r.a[j];return;}
  for(int j=0;j<4;j++){uint64_t x=a[j],y=b[j],z=r.a[j],w=r.b[j],u=~(x|y),v=~(z|w);a[j]=(u&z)|(x&v)|(y&w);b[j]=(u&w)|(y&v)|(x&z);}}
};
struct Linear {
 int p;array<LinRow,200> pivot;array<bool,200>used{};
 Linear(int p):p(p){}
 bool equation(LinRow r,int v){r.set(200,(p-v)%p);for(;;){int i=r.first();if(i>=200)return i!=200;if(!used[i]){if(r.get(i)==2)r.neg(p);pivot[i]=r;used[i]=true;return true;}LinRow t=pivot[i];if(r.get(i)==1)t.neg(p);r.add(t,p);}}
 // Return the fixed value of a linear form, or -1 if a free variable remains.
 int fixed(LinRow r)const{for(;;){int i=r.first();if(i>=200)return i==200?r.get(200):0;if(!used[i])return -1;LinRow t=pivot[i];if(r.get(i)==1)t.neg(p);r.add(t,p);}}
};
LinRow VF[2][100][4],HF[2][120][4],DF[2][1260][4];
int vd[2][4][3],hd[2][4][21];
vector<array<int,2>> dirs[2]={{{1,0},{0,1},{1,1}},{{1,0},{0,1},{1,1},{1,2}}};
D compat[16][512][21];
void affine_init(){
 for(int k=0;k<2;k++){int p=k+2;for(int d=0;d<(int)dirs[k].size();d++){auto[a,b]=dirs[k][d];vd[k][d][0]=a;vd[k][d][1]=b;vd[k][d][2]=0;
  for(int j=0;j<21;j++)hd[k][d][j]=(a*HH[j][0]+b*HH[j][1])%p;
  for(int v=0;v<100;v++){VF[k][v][d].set(v,a);VF[k][v][d].set(100+v,b);}
  for(int s=0;s<120;s++)for(int v:SS[s])HF[k][s][d].add(VF[k][v][d],p);
  for(int e=0;e<1260;e++){auto[s,t]=FF[e];DF[k][e][d]=HF[k][s][d];LinRow q=HF[k][t][d];q.neg(p);DF[k][e][d].add(q,p);}
 }}
 for(int m=0;m<16;m++)for(int n=0;n<512;n++)for(int i=0;i<21;i++)for(int j=0;j<21;j++)if(i!=j){int a=((HH[i][0]-HH[j][0]+6)%2)*2+(HH[i][1]-HH[j][1]+6)%2;int b=((HH[i][0]-HH[j][0]+6)%3)*3+(HH[i][1]-HH[j][1]+6)%3;if((m>>a&1)&&(n>>b&1))compat[m][n][i]|=1u<<j;}
}
int constant(int m,const int*q){int v=-1;for(;m;m&=m-1){int z=q[__builtin_ctz(m)];if(v>=0&&v!=z)return -1;v=z;}return v;}
bool affine(State&st,bool&chg,bool edges=true){
 // Build exact affine hull constraints of all view and seating domains.
 // Any true coloring extends the equations; no integer/one-hot relaxation
 // is ever used in the reverse direction to claim a witness.
 Linear L[2]={Linear(2),Linear(3)};
 for(int k=0;k<2;k++)for(int d=0;d<(int)dirs[k].size();d++){
  for(int v=0;v<100;v++){int z=constant(st.x[v],vd[k][d]);if(z>=0&&!L[k].equation(VF[k][v][d],z))return false;}
  for(int s=0;s<120;s++){int z=constant(st.h[s],hd[k][d]);if(z>=0&&!L[k].equation(HF[k][s][d],z))return false;}
 }
 for(int k=0;k<2;k++)for(int d=0;d<(int)dirs[k].size();d++){
  for(int v=0;v<100;v++){int z=L[k].fixed(VF[k][v][d]);if(z<0)continue;int m=0;for(int c=0;c<3;c++)if(vd[k][d][c]==z)m|=1<<c;m&=st.x[v];if(!m)return false;if(m!=st.x[v])st.x[v]=m,chg=true;}
  for(int s=0;s<120;s++){int z=L[k].fixed(HF[k][s][d]);if(z<0)continue;D m=0;for(D x=st.h[s];x;x&=x-1){int j=__builtin_ctz(x);if(hd[k][d][j]==z)m|=1u<<j;}if(!restrictH(st,s,m,chg))return false;}
 }
 if(!edges)return true;
 for(int e=0;e<1260;e++){int masks[2]={15,511};auto[s,t]=FF[e];
  for(int k=0;k<2;k++){int p=k+2;for(int d=0;d<(int)dirs[k].size();d++){int z=L[k].fixed(DF[k][e][d]);if(z<0)continue;auto[a,b]=dirs[k][d];for(int i=0;i<p*p;i++)if((a*(i/p)+b*(i%p))%p!=z)masks[k]&=~(1<<i);}}
  if(masks[0]==15&&masks[1]==511)continue;
  // CRT differences: unequal 0..5 counts imply at least one modular
  // mismatch. Filter both histogram domains by these exact affine projections.
  D u=0,v=0;for(D x=st.h[s];x;x&=x-1){int j=__builtin_ctz(x);D y=st.h[t]&compat[masks[0]][masks[1]][j];if(y)u|=1u<<j,v|=y;}
  if(!restrictH(st,s,u,chg)||!restrictH(st,t,v,chg))return false;
 }
 return true;
}
