// A77, exact kernel-displacement rank-one obstruction. All arithmetic in F5.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <map>
using namespace std;
using Vec=array<int,2>;using Ten=array<int,4>;using Pair=array<int,2>;
int mod(int x){return (x%5+5)%5;}int inv[]={0,1,3,2,4};Vec vv[25];int dot[25][25],cov[25][25],mul[5][25],add[25][25],cube[25];
int enc(Vec v){return mod(v[0])+5*mod(v[1]);}Ten dec(int n){Ten t;for(int&i:t)i=n%5,n/=5;return t;}int encT(Ten t){int n=0;for(int i=3;i>=0;i--)n=n*5+mod(t[i]);return n;}
void prep(){for(int i=0;i<25;i++)vv[i]={i%5,i/5};for(int i=0;i<25;i++){for(int k=0;k<5;k++)mul[k][i]=enc({k*vv[i][0],k*vv[i][1]});for(int j=0;j<25;j++){dot[i][j]=mod(vv[i][0]*vv[j][0]+vv[i][1]*vv[j][1]);add[i][j]=enc({vv[i][0]+vv[j][0],vv[i][1]+vv[j][1]});}}}
void prepT(Ten t){for(int a=0;a<25;a++)for(int b=0;b<25;b++){Vec u{};for(int k=0;k<2;k++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)u[k]+=vv[a][i]*vv[b][j]*t[i+j+k];cov[a][b]=enc(u);}for(int a=0;a<25;a++)cube[a]=dot[cov[a][a]][a];}
int ev(int a,int b,int c){return dot[cov[a][b]][c];}
Ten transform(Ten t,int a,int b){Ten out{};int m[2][2]={{vv[a][0],vv[a][1]},{vv[b][0],vv[b][1]}};for(int k=0;k<4;k++){int i0=k>=3,i1=k>=2,i2=k>=1,z=0;for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int l=0;l<2;l++)z+=m[i0][i]*m[i1][j]*m[i2][l]*t[i+j+l];out[k]=mod(z);}return out;}
vector<int> reps(){bool seen[625]{};vector<int> out;for(int r=0;r<625;r++)if(!seen[r]){out.push_back(r);int n=0;for(int a=1;a<25;a++)for(int b=1;b<25;b++)if(mod(vv[a][0]*vv[b][1]-vv[a][1]*vv[b][0])){int t=encT(transform(dec(r),a,b));if(!seen[t])seen[t]=true,n++;}cerr<<"ORBIT "<<r<<' '<<n<<endl;}return out;}
template<int N>struct Lin{int a[N][N+1]{};bool used[N]{};int rank=0;bool put(array<int,N+1>w){for(int j=0;j<N;j++){w[j]=mod(w[j]);if(!w[j])continue;if(used[j]){int z=w[j];for(int k=j;k<=N;k++)w[k]=mod(w[k]-z*a[j][k]);}else{int z=inv[w[j]];for(int k=j;k<=N;k++)a[j][k]=mod(w[k]*z);used[j]=true;rank++;return true;}}return mod(w[N])==0;}};
struct Off{Pair x[3];Lin<4> ld;};
bool diffs(Off& o){for(int x=0;x<3;x++)for(int r=0;r<3;r++)if(r!=x){int z=3-x-r;for(int i=0;i<2;i++){int v=o.x[x][i],w=o.x[x][i^1];array<int,5> eq{};for(int k=0;k<2;k++){if(r)eq[(r-1)*2+k]+=vv[v][k];if(x)eq[(x-1)*2+k]-=vv[v][k];}eq[4]=-ev(o.x[z][0],o.x[z][1],w);if(!o.ld.put(eq))return false;}}return true;}
vector<Off> getOff(){vector<Off> out;long long all=0;for(int a0=1;a0<25;a0++)for(int a1=a0;a1<25;a1++)for(int b0=1;b0<25;b0++)for(int b1=b0;b1<25;b1++){int c00=cov[a0][b0],c01=cov[a1][b1],c10=cov[a0][b1],c11=cov[a1][b0];for(int c0=1;c0<25;c0++)if(dot[c00][c0]==1&&dot[c01][c0]==1)for(int c1=1;c1<25;c1++)if(dot[c10][c1]==1&&dot[c11][c1]==1){all++;Off o{{{a0,a1},{b0,b1},{c0,c1}}, {}};if(diffs(o))out.push_back(o);}}cerr<<"OFF "<<all<<" diffs "<<out.size()<<endl;return out;}
#include <numeric>
#include <chrono>
#include <functional>
#include <set>
using Row=array<int,4>;using Tuple=array<Row,3>;using Bform=array<int,3>;
int bcov[25],Bval[25][25];
void prepB(Bform b){for(int a=0;a<25;a++){bcov[a]=enc({vv[a][0]*b[0]+vv[a][1]*b[1],vv[a][0]*b[1]+vv[a][1]*b[2]});for(int z=0;z<25;z++)Bval[a][z]=dot[bcov[a]][z];}}
template<int N>vector<array<int,N>> solutions(const Lin<N>&l){vector<int>free;for(int j=0;j<N;j++)if(!l.used[j])free.push_back(j);int n=1;for(int j:free)n*=5;vector<array<int,N>>out;for(int c=0;c<n;c++){auto x=array<int,N>{};int z=c;for(int j:free)x[j]=z%5,z/=5;for(int j=N-1;j>=0;j--)if(l.used[j]){int s=l.a[j][N];for(int k=j+1;k<N;k++)s-=l.a[j][k]*x[k];x[j]=mod(s);}out.push_back(x);}return out;}
vector<Bform> repsB(Ten c){bool seen[125]{};vector<Bform>out;for(int n=0;n<125;n++)if(!seen[n]){Bform b={n%5,n/5%5,n/25};out.push_back(b);for(int a=0;a<25;a++){int z=0,k=1;for(int i=0;i<3;i++){z+=k*mod(b[i]+vv[a][0]*c[i]+vv[a][1]*c[i+1]);k*=5;}seen[z]=true;}}return out;}
using Support=array<vector<Pair>,25>;
Support support(const Off&o,int x){int a=o.x[x][0],b=o.x[x][1],r=(x+1)%3,z=(x+2)%3;int p=cov[a][b],q=cov[o.x[r][0]][o.x[r][1]],s=cov[o.x[z][0]][o.x[z][1]];int t=mod(1-Bval[a][b]),u=mod(1-Bval[o.x[r][0]][o.x[r][1]]-Bval[o.x[z][0]][o.x[z][1]]);
 Lin<4>L;auto eq=[&](int i,int c,int j,int d,int rhs){array<int,5>w{};for(int k=0;k<2;k++){w[2*i+k]+=vv[c][k];w[2*j+k]+=vv[d][k];}w[4]=rhs;return L.put(w);};Support out;if(!eq(0,p,0,0,t)||!eq(1,p,0,0,t)||!eq(0,q,1,s,u)||!eq(0,s,1,q,u))return out;
 for(auto&v:solutions(L)){int j=enc({v[0],v[1]}),k=enc({v[2],v[3]});int f=add[cov[j][k]][add[bcov[j]][bcov[k]]];out[f].push_back({j,k});}return out;
}
vector<vector<array<int,3>>> classes;vector<array<int,12>> maskSigns;
void initCode(){int dual[16]{};for(int w=0;w<16;w++)for(int j=0;j<12;j++)if(__builtin_parity(w&(j+4)))dual[w]|=1<<j;map<int,vector<array<int,3>>>cl;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),c=m;for(int d:dual)c=min(c,m^d);cl[c].push_back({i,j,k});}for(auto&kv:cl)classes.push_back(kv.second);assert(classes.size()==116);for(int m=0;m<4096;m++){int x=0;array<int,12>s{};for(int j=0;j<12;j++){if(m>>j&1)x^=j+4;s[j]=m>>j&1?-1:1;}if(!x)maskSigns.push_back(s);}assert(maskSigns.size()==256);}
int h(int i){return (i%4)>=2;}int uix(int i){assert(h(i));return (i/4)*2+i%4-2;}
long long combo=0,crossPass=0,topPass=0,centerPass=0,centSols=0,doubles=0,nonDouble=0,bcases=0;int maxNull=0;
void addx(array<int,10>&eq,const array<int,12>&x,int i,int k){if(h(i))eq[uix(i)]+=k;else eq[9]-=k*x[i];}
int baseT(const array<int,12>&w,int i,int j,int k){return ev(w[i],w[j],w[k])+h(i)*Bval[w[j]][w[k]]+h(j)*Bval[w[i]][w[k]]+h(k)*Bval[w[i]][w[j]];}

struct Profile {array<int,12> m{};int mark;};
vector<array<int,6>> offm;
int av4[625][625],mv4[5][625],proj4[625];
int enc4(int x,int r,int w){return mod(x)+5*mod(r)+25*w;}
void prep4(){for(int a=0;a<625;a++){array<int,4>q{};int z=a;for(int&i:q)i=z%5,z/=5;for(int b=0;b<625;b++){int v=b,s=0,k=1;for(int j=0;j<4;j++){s+=k*mod(q[j]+v%5);v/=5;k*=5;}av4[a][b]=s;}for(int k=0;k<5;k++){int s=0,p=1;for(int j=0;j<4;j++)s+=p*mod(k*q[j]),p*=5;mv4[k][a]=s;}if(a){int j=0;while(!q[j])j++;proj4[a]=mv4[inv[q[j]]][a];}} // mv4 inv row of the same a already initialized
 array<int,6>m{};function<void(int,int)>rec=[&](int i,int left){if(i==6){if(!left)offm.push_back(m);return;}for(int k=0;k<=left;k++){m[i]=k;rec(i+1,left-k);}};rec(0,6);
}
vector<Profile> profiles(const array<int,12>&w){vector<Profile>out;for(auto&m:offm){array<int,12>mm{};int z=0,j=0;for(int i=0;i<12;i++){mm[i]=h(i)?1:m[j++];z=add[z][mul[mod(2*mm[i]+1)][w[i]]];}for(int t=0;t<12;t++)if(h(t)&&add[z][mul[2][w[t]]]==0){Profile p{mm,t};p.m[t]++;out.push_back(p);}}return out;}
long long rzpair=0,rfpair=0,rzsum=0,rfsum=0;
long long profileW=0,profs=0,zeroD=0,zeroForbidden=0,mixedReject=0,realSurvive=0,tryProf=0;
bool getForbidden(const array<int,12>&y,array<bool,625>&F){for(int i=1;i<255;i++){int z=0;auto&s=maskSigns[i];for(int j=0;j<12;j++)if(s[j]==-1)z=av4[z][y[j]];if(!z)return false;F[mv4[4][z]]=true;}return true;}
bool pairTest(const array<int,12>&y,const Profile&p,int d,const array<bool,625>&F){vector<int>a;for(int i=0;i<12;i++)for(int j=0;j<p.m[i];j++){int z=mv4[2][y[i]];if(i==p.mark&&j==0)z=av4[z][d];if(!z){rzpair++;return false;}if(F[z]){rfpair++;return false;}a.push_back(z);}assert(a.size()==13);int cnt[625]{};for(int v:a)++cnt[proj4[v]]; // used only for ordering the subset-sum calculation
 // repeated labels first; otherwise no restriction on pair order
 sort(a.begin(),a.end(),[&](int x,int y){return cnt[proj4[x]]==cnt[proj4[y]]?x<y:cnt[proj4[x]]>cnt[proj4[y]];});
 bool seen[625]{};int sums[625],n=1;seen[0]=true;sums[0]=0;for(int v:a){int N=n;for(int j=0;j<N;j++){int z=av4[sums[j]][v];if(!z){rzsum++;return false;}if(F[z]){rfsum++;return false;}if(!seen[z])seen[z]=true,sums[n++]=z;}}return true;}
void actual(const array<int,12>&w,const array<int,12>&x,const vector<Profile>&ps){array<int,12>y{};for(int i=0;i<12;i++)y[i]=enc4(x[i],h(i),w[i]);array<bool,625>F{};if(!getForbidden(y,F)){zeroForbidden++;return;}for(auto&p:ps){tryProf++;int dx=0;for(int i=0;i<12;i++)dx-=(2*p.m[i]+1)*x[i];int d=mod(dx);if(!d){zeroD++;continue;}if(!pairTest(y,p,d,F)){mixedReject++;continue;}realSurvive++;cout<<"ACTUAL SURVIVE mark "<<p.mark<<" d "<<d<<" y";for(int v:y)cout<<' '<<v;cout<<" m";for(int v:p.m)cout<<' '<<v;cout<<endl;}}
void extend(const Tuple&w0,array<int,3>ls){array<int,12>w{},x{};for(int i=0;i<12;i++){w[i]=w0[i/4][i%4];if(!h(i))x[i]=mod(1-dot[ls[i/4]][w[i]]);}combo++;
 // G2 with two support, one off; all x terms involve only known x_off.
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){int k=8+(i^j),b=4+j;int s=baseT(w,i,b,k)+x[i]*h(b)*h(k)+x[b]*h(i)*h(k)+x[k]*h(i)*h(b);if(mod(s)!=1)return;}crossPass++;
 Lin<9>lin;
 for(auto&cl:classes){array<int,10>eq{};eq[9]=1;for(auto tri:cl){auto [i,j,k]=tri;eq[9]-=baseT(w,i,j,k);addx(eq,x,i,h(j)*h(k));addx(eq,x,j,h(i)*h(k));addx(eq,x,k,h(i)*h(j));}if(!lin.put(eq))return;}topPass++;
 // Centered form is 3x(r^2-1)+3rB(w,w)+C(w^3)+L(r,w).
 for(int m=0;m<256;m++){auto&s=maskSigns[m];int t=0,z=0,u=0;for(int i=0;i<12;i++){t+=s[i]*h(i);z=add[z][mul[mod(s[i])][w[i]]];if(!h(i))u+=s[i]*x[i];}t=mod(3*t);z=mul[3][z];int a=mod(3*(t*t-1));array<int,10>eq{};eq[9]=(m==0?1:m==255?4:0)-a*3*u-3*t*Bval[z][z]-cube[z];for(int i=0;i<12;i++)if(h(i))eq[uix(i)]=a*3*s[i];eq[6]=t;eq[7]=vv[z][0];eq[8]=vv[z][1];if(!lin.put(eq))return;}centerPass++;maxNull=max(maxNull,9-lin.rank);
 auto ps=profiles(w);profs+=ps.size();if(!ps.empty())profileW++;for(auto&s:solutions(lin)){centSols++;for(int i=0;i<12;i++)if(h(i))x[i]=s[uix(i)];int d=0;for(int r=0;r<3;r++)if(w[4*r]==w[4*r+1]&&x[4*r]==x[4*r+1]&&w[4*r+2]==w[4*r+3]&&x[4*r+2]==x[4*r+3])d++;if(d)doubles++;else nonDouble++;actual(w,x,ps);}
}
int main(int argc,char**argv){prep();initCode();prep4();for(int root:reps())if(root&&(argc==1||root==atoi(argv[1]))){auto start=chrono::steady_clock::now();auto c=dec(root);prepT(c);auto off=getOff();auto bs=repsB(c);cout<<"FORM "<<root<<" off "<<off.size()<<" B "<<bs.size()<<endl;combo=crossPass=topPass=centerPass=centSols=doubles=nonDouble=bcases=0;maxNull=0;rzpair=rfpair=rzsum=rfsum=0;profileW=profs=zeroD=zeroForbidden=mixedReject=realSurvive=tryProf=0;for(auto&b:bs){prepB(b);for(auto&o:off){auto ds=solutions(o.ld);assert(ds.size()==1);int db=enc({ds[0][0],ds[0][1]}),dc=enc({ds[0][2],ds[0][3]});auto a=support(o,0),b1=support(o,1),c1=support(o,2);bcases++;for(int l=0;l<25;l++){int lb=add[l][db],lc=add[l][dc];for(auto&p:a[l])for(auto&q:b1[lb])for(auto&r:c1[lc]){Tuple w={Row{o.x[0][0],o.x[0][1],p[0],p[1]},Row{o.x[1][0],o.x[1][1],q[0],q[1]},Row{o.x[2][0],o.x[2][1],r[0],r[1]}};extend(w,{l,lb,lc});}}}}cout<<"DONE "<<root<<" bcases "<<bcases<<" combo "<<combo<<" cross "<<crossPass<<" top "<<topPass<<" centered "<<centerPass<<" solutions "<<centSols<<" double "<<doubles<<" nonDouble "<<nonDouble<<" null "<<maxNull<<" profileW "<<profileW<<" profs "<<profs<<" zeroForbidden "<<zeroForbidden<<" tried "<<tryProf<<" zeroD "<<zeroD<<" mixedReject "<<mixedReject<<" actualSurvive "<<realSurvive<<" reasons "<<rzpair<<' '<<rfpair<<' '<<rzsum<<' '<<rfsum<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
