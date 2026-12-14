#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using T=array<int,4>;using P=array<int,16>;using F=array<P,18>;struct Full{F B;bool normalized;};struct Opt{P B;bool normalized;vector<Full> full;};using Table=map<int,vector<Opt>>;Table tab[2][17];int inv[17],pw[17][17],bc[16][16];int mod(int x){x%=17;return x<0?x+17:x;}
vector<int> bits(unsigned mask){vector<int>v;for(int z=0;z<17;z++)if(mask>>z&1)v.push_back(z);return v;}
vector<unsigned> orbits(int n){set<unsigned>seen;vector<unsigned>r;for(unsigned M=0;M<(1u<<17);M++)if(__builtin_popcount(M)==n&&!seen.count(M)){r.push_back(M);auto V=bits(M);for(int a=1;a<17;a++)for(int b=0;b<17;b++){unsigned m=0;for(int z:V)m|=1u<<mod(a*z+b);seen.insert(m);}}return r;}
int key(T a){sort(a.begin(),a.end());int n=0;for(int x:a)n=n*17+x;return n;}T unkey(int k){T a;for(int i=3;i>=0;i--)a[i]=k%17,k/=17;return a;}
int proj(int x,int y,int d){return d==17?mod(x):mod(y-d*x);}
void addshape(int ray,vector<int>N,array<int,17>rows,int d){int cx=0,cy=0;for(int z:N){cx+=z/17;cy+=z%17;}cx=mod(cx*inv[N.size()]);cy=mod(cy*inv[N.size()]);F base{};for(int f=0;f<18;f++)for(int m=8;m<=15;m++){int t=0;for(int x=0;x<17;x++)for(int y=0;y<17;y++)if(rows[x]>>y&1)t+=pw[proj(x-cx,y-cy,f)][m];for(int z:N)t-=pw[proj(z/17-cx,z%17-cy,f)][m];base[f][m]=mod(t);}
 vector<int>v;int center=0;for(int z:N){int r=mod(z%17-d*(z/17));v.push_back(r);center+=r;}center=mod(center*inv[N.size()]);for(int &x:v)x=mod(x-center);P B{};for(int m=0;m<=15;m++){int s=0;for(int x=0;x<17;x++)for(int y=0;y<17;y++)if(rows[x]>>y&1)s+=pw[mod(y-d*x-center)][m];for(int x:v)s-=pw[x][m];B[m]=mod(s);if(m<8)assert(B[m]==0);}cerr<<"shape ray="<<ray<<" n="<<N.size()<<" B=";for(int m=8;m<=15;m++)cerr<<B[m]<<",";cerr<<"\n";
 for(int l=1;l<17;l++)for(int c=0;c<(N.size()==3?17:1);c++){T A{};for(int j=0;j<(int)v.size();j++)A[j]=mod(l*v[j]+c);if(N.size()==3)A[3]=mod(-3*c);int k=key(A);Opt o{};o.normalized=l==1;for(int m=8;m<=15;m++){int s=0;for(int j=8;j<=m;j++)s+=B[j]*pw[l][j]*bc[m][j]*pw[c][m-j];o.B[m]=mod(s);}if(d==5&&((ray==0&&(N.size()==3||N[1]==25))||(ray==1&&(N.size()==3||N[1]==30)))){int slope=ray==0?8:13;int tx=mod(c*inv[mod(slope-5)]),ty=mod(c+5*tx);Full full{};full.normalized=l==1;for(int f=0;f<18;f++)for(int m=8;m<=15;m++){int t=0;for(int j=8;j<=m;j++)t+=base[f][j]*pw[l][j]*bc[m][j]*pw[proj(tx,ty,f)][m-j];full.B[f][m]=mod(t);}assert(full.B[5]==o.B);o.full.push_back(full);}auto &V=tab[ray][o.B[8]][k];bool found=false;for(auto &u:V)if(u.B==o.B){u.normalized|=o.normalized;for(auto &f:o.full){bool same=false;for(auto &g:u.full)if(g.B==f.B){g.normalized|=f.normalized;same=true;}if(!same)u.full.push_back(f);}found=true;}if(!found)V.push_back(o);}}
int lag(const vector<int>&X,const vector<int>&Y,int z){int v=0;for(int i=0;i<(int)X.size();i++){int t=Y[i];for(int j=0;j<(int)X.size();j++)if(i!=j)t=mod(t*(z-X[j])*inv[mod(X[i]-X[j])]);v+=t;}return mod(v);}
bool fit(const vector<int>&X,const vector<int>&Y,int d){if((int)X.size()<=d+1)return true;auto v=Y;for(int k=1;k<(int)X.size();k++){for(int i=X.size()-1;i>=k;i--)v[i]=mod((v[i]-v[i-1])*inv[mod(X[i]-X[i-k])]);if(k>d&&v[k])return false;}return true;}
long long tested,ampcases,pairs,trackpass,profpass,finals,scalarheavy,fullpass,rowpass,nonunique,radonpass;int h;unsigned Em,Hm;int w[17],amp[17];vector<int> units,dirty,clean;const vector<Opt>*options[17];P chosen[17];const Opt* selected[17];F fchosen[17];int ratio[18];int A0,A1;int ray;T T0,T1;
using Row=array<int,17>;
const unsigned mask=135711;
void heavy2(){++fullpass;int z=__builtin_ctz(Hm),c[18][9]={};int sv[4];int k=mod((z-A0)*inv[mod(A1-A0)]);for(int j=0;j<4;j++)sv[j]=mod(T0[j]+k*(T1[j]-T0[j]));for(int f=0;f<18;f++)if(!(mask>>f&1))for(int j=1;j<=8;j++){vector<int>Y;for(int u:units)Y.push_back(mod(fchosen[u][f][16-j]*inv[w[u]]));c[f][j]=mod(-w[z]*lag(units,Y,z));}
 int slope=ray==0?8:13;
 for(int ix=0;ix<4;ix++)for(int p=0;p<17;p++){if(!p&&ix)continue;int ex[18][17]={};for(int j=0;j<4;j++){int t=j==ix?p:0;int x=mod((sv[j]-t)*inv[mod(slope-5)]),y=mod(sv[j]+5*x);for(int f=0;f<18;f++)ex[f][proj(x,y,f)]++;}vector<Row> R[18];bool ok=1;for(int f=0;f<18;f++){if(mask>>f&1){Row r;for(int x=0;x<17;x++)r[x]=2+ex[f][x];R[f].push_back(r);continue;}int high[17];for(int x=0;x<17;x++){int v=ex[f][x];for(int j=1;j<=8;j++)v+=c[f][j]*pw[x][j];high[x]=mod(v);}for(int c0=0;c0<17;c0++){Row r;int mass=0;bool valid=1;for(int x=0;x<17;x++){int v=mod(high[x]+c0);if(v>14){valid=0;break;}r[x]=v;mass+=v;}if(valid&&mass==38)R[f].push_back(r);}if(R[f].empty()){ok=0;break;}}
 if(!ok)continue;++rowpass;bool unique=1;for(int f=0;f<18;f++)if(R[f].size()!=1)unique=0;if(!unique){++nonunique;continue;}for(int x=0;x<17&&ok;x++)for(int y=0;y<17;y++){int v=-38;for(int f=0;f<18;f++)v+=R[f][0][proj(x,y,f)];if(v<0||v>34||v%17){ok=0;break;}}if(ok){++radonpass;cout<<"RADON SURVIVOR E="<<Em<<" H="<<Hm<<" ray="<<ray<<" p="<<p<<" ix="<<ix<<endl;}}
}
void fullchoose(int n){if(n==(int)dirty.size()){
 for(int f=0;f<18;f++){if(mask>>f&1)continue;vector<int>X,Y;for(int i=0;i<4-h;i++){int z=dirty[i];X.push_back(z);Y.push_back(mod(fchosen[z][f][9]*inv[w[z]]));}for(int z:clean){int B8=mod(amp[z]*ratio[f]);assert(B8);int B9=mod(w[z]*lag(X,Y,z));int c=mod(B9*inv[mod(9*B8)]);for(int m=8;m<=15;m++)fchosen[z][f][m]=mod(bc[m][8]*B8*pw[c][m-8]);}for(int m=9;m<=15;m++){vector<int>V;for(int z:units)V.push_back(mod(fchosen[z][f][m]*inv[w[z]]));if(!fit(units,V,m-6-h))return;}}
 heavy2();return;}
 int z=dirty[n];for(const auto&o:selected[z]->full){if(z==A0&&!o.normalized)continue;fchosen[z]=o.B;bool ok=1;for(int f=0;f<18&&ok;f++)if(!(mask>>f&1))for(int m=9;m<=15;m++)if(n+1>m-5-h){vector<int>X,Y;for(int i=0;i<=n;i++){int v=dirty[i];X.push_back(v);Y.push_back(mod(fchosen[v][f][m]*inv[w[v]]));}if(!fit(X,Y,m-6-h)){ok=0;break;}}if(ok)fullchoose(n+1);}}
void check(int n){if(n==(int)dirty.size()){
  ++profpass;vector<int>X,Y;for(int i=0;i<4-h;i++){int z=dirty[i];X.push_back(z);Y.push_back(mod(chosen[z][9]*inv[w[z]]));}for(int z:clean){int B9=mod(w[z]*lag(X,Y,z));int c=mod(B9*inv[mod(9*amp[z])]);for(int m=8;m<=15;m++)chosen[z][m]=mod(bc[m][8]*amp[z]*pw[c][m-8]);}
  for(int m=10;m<=15;m++){vector<int> vals;for(int z:units)vals.push_back(mod(chosen[z][m]*inv[w[z]]));if(!fit(units,vals,m-6-h))return;}
  ++finals;
  if(h==1){int z=__builtin_ctz(Hm),c[9]={};int ex[17]={};int s=mod((z-A0)*inv[mod(A1-A0)]);for(int j=0;j<4;j++)ex[mod(T0[j]+s*(T1[j]-T0[j]))]++;
   for(int j=1;j<=8;j++){vector<int> Y;for(int u:units)Y.push_back(mod(chosen[u][16-j]*inv[w[u]]));c[j]=mod(-w[z]*lag(units,Y,z));}
   int good=0;for(int c0=0;c0<17;c0++){int mass=0;bool ok=1;for(int x=0;x<17;x++){int f=c0+ex[x];for(int j=1;j<=8;j++)f+=c[j]*pw[x][j];f=mod(f);if(f>14){ok=0;break;}mass+=f;}if(ok&&mass==38)good++;}if(!good)return;
  }
  ++scalarheavy;if(h==1){fullchoose(0);return;}cout<<"W h="<<h<<" E="<<Em<<" H="<<Hm<<" ray="<<ray<<" anchors="<<A0<<","<<A1<<" T0=";for(int a:T0)cout<<a<<",";cout<<" T1=";for(int a:T1)cout<<a<<",";cout<<" B8=";for(int z:units)cout<<amp[z]<<",";cout<<"\n";return;}
 int z=dirty[n];for(const auto&o:*options[z]){if(z==A0&&!o.normalized)continue;chosen[z]=o.B;selected[z]=&o;bool ok=1;for(int m=9;m<=15;m++)if(n+1>m-5-h){vector<int>X,Y;for(int i=0;i<=n;i++){int v=dirty[i];X.push_back(v);Y.push_back(mod(chosen[v][m]*inv[w[v]]));}if(!fit(X,Y,m-6-h)){ok=0;break;}}if(ok)check(n+1);}}
void solve(){
 sort(dirty.begin(),dirty.end(),[](int a,int b){return pair<int,int>{amp[a]!=0,a}<pair<int,int>{amp[b]!=0,b};});A0=dirty[0];A1=dirty[1];int iz=inv[mod(A1-A0)];
 for(ray=0;ray<2;ray++)for(auto &[k0,v0]:tab[ray][amp[A0]]){bool norm=0;for(auto&o:v0)norm|=o.normalized;if(!norm)continue;T0=unkey(k0);options[A0]=&v0;for(auto &[k1,v1]:tab[ray][amp[A1]]){T1=unkey(k1);options[A1]=&v1;do{++pairs;bool ok=1;for(int i=2;i<(int)dirty.size();i++){int z=dirty[i],s=mod((z-A0)*iz);T t;for(int j=0;j<4;j++)t[j]=mod(T0[j]+s*(T1[j]-T0[j]));auto &M=tab[ray][amp[z]];auto it=M.find(key(t));if(it==M.end()){ok=0;break;}options[z]=&it->second;}if(ok){++trackpass;check(0);}}while(next_permutation(T1.begin(),T1.end()));}}
}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int x=0;x<17;x++){pw[x][0]=1;for(int k=1;k<17;k++)pw[x][k]=pw[x][k-1]*x%17;}for(int i=0;i<16;i++){bc[i][0]=bc[i][i]=1;for(int j=1;j<i;j++)bc[i][j]=(bc[i-1][j-1]+bc[i-1][j])%17;}
 int mode=argc>1?atoi(argv[1]):0;assert(mode>=0&&mode<=2);
 if(mode==0){
 addshape(0,{0,25,50},{65792,4112,257,128,1,32,2,16384,8192,64,1024,8,4,32768,2048,65536,512},5);
 addshape(1,{0,30,43},{514,513,257,32,65536,32768,64,16384,4,8192,8192,128,4096,8,2048,1024,16},5);
 addshape(0,{0,25,58,190},{144,9,65536,4608,256,64,1,32,8192,4,2,18432,128,8,1024,32768,256},5);
 addshape(0,{0,25,58,256},{160,10,65536,5120,256,64,1,2048,128,16,2,16384,256,4,1,40960,512},5);
 addshape(1,{0,30,56,194},{9216,18,512,9,256,16384,128,64,4,1,32,73728,128,32768,4096,2048,32},5);
 addshape(1,{0,30,56,263},{5120,10,512,5,256,16384,128,1,256,32768,32,8192,64,65536,32,10240,16},5);
 for(auto &[key,opts]:tab[0][2])for(auto &opt:opts)if(!opt.full.empty()){for(int f=0;f<18;f++)ratio[f]=mod(opt.full[0].B[f][8]*inv[2]);break;}
 }else if(mode==1){addshape(0,{0,17,51,187},{16640,130,1,1040,8,1,64,1,1,8192,4096,65568,512,4,1,2048,32768},4);}
 else{addshape(0,{0,19,76,95},{1536,272,4,256,68,3,16384,4096,128,1024,2048,32,65536,1,8,32768,8192},5);addshape(1,{0,32,77,92},{2112,288,128,1,65540,8194,32768,16,128,512,1024,4096,16384,32768,1,8,512},5);}
 for(h=0;h<=1;h++){tested=ampcases=pairs=trackpass=profpass=finals=scalarheavy=fullpass=rowpass=nonunique=radonpass=0;for(unsigned E:orbits(6+h)){Em=E;auto thin=bits(E);unsigned Z=((1u<<17)-1)^E;auto rich=bits(Z);for(int z:rich){int v=16;for(int a:thin)v=mod(v*(z-a));w[z]=v;assert(v);}for(unsigned H=Z;;H=(H-1)&Z){if(__builtin_popcount(H)==h){Hm=H;units=bits(Z^H);int q=1;for(int i=0;i<3-h;i++)q*=17;for(int n=0;n<q;n++){if(mode==1&&n)continue;int a=n%17,b=n/17%17,c=n/289;dirty.clear();clean.clear();bool ok=1;for(int z:units){int v=mod(w[z]*(a+b*z+c*z*z));amp[z]=v;if(mode==0){if(v==1||v==16)clean.push_back(z);else if(v==0||v==2||v==15)dirty.push_back(z);else{ok=0;break;}}else if(mode==1){dirty.push_back(z);}else{if(v==1||v==4||v==13||v==16)dirty.push_back(z);else{ok=0;break;}}}++tested;if(!ok||dirty.size()<5)continue;++ampcases;solve();}}if(!H)break;}}
 cout<<"mode="<<mode<<" h="<<h<<" tested="<<tested<<" amp="<<ampcases<<" pairs="<<pairs<<" trackpass="<<trackpass<<" profpass="<<profpass<<" finals="<<finals<<" scalarheavy="<<scalarheavy<<" full="<<fullpass<<" rows="<<rowpass<<" nonunique="<<nonunique<<" radon="<<radonpass<<endl;
 if(mode==0&&h==1)assert(finals==2028&&fullpass==2028&&rowpass==43940&&nonunique==0&&radonpass==0);else assert(finals==0);
 }
}
