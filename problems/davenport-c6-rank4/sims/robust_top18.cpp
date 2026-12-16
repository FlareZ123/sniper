// Exact rank-one contraction / robust outlier obstruction for family B.
// Developed from A77's rankone-kernel77.cpp (939e221462cb691b06990cbcd2a5e8960de0c02a).
// Usage: robust_top18 PRIME [CUBIC_ORBIT [SIGN_PRODUCT_CASE]].
// PRIME <= 17; small fields 5,7 run without stabilizer pruning.
// A top survivor is allowed arbitrary linear lower-degree terms and arbitrary
// K coordinates at the six supported positions. Only necessary top identities
// and the marked outlier test are used.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <map>
#include <set>
#include <chrono>
using namespace std;
constexpr int MAX=300;int p,n,inv[300];using Vec=array<int,2>;using Ten=array<int,4>;using Pair=array<int,2>;
Vec vv[MAX];int dot[MAX][MAX],cov[MAX][MAX],mul[300][MAX],ad[MAX][MAX],cube[MAX];vector<int> sol2[MAX][MAX];
int md(int x){x%=p;return x<0?x+p:x;}int enc(Vec v){return md(v[0])+p*md(v[1]);}Ten dec(int n){Ten t;for(int&i:t)i=n%p,n/=p;return t;}int encT(Ten t){int n=0;for(int i=3;i>=0;i--)n=n*p+md(t[i]);return n;}
void prep(){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(md(i*j)==1){inv[i]=j;break;}for(int i=0;i<n;i++)vv[i]={i%p,i/p};for(int i=0;i<n;i++){for(int k=0;k<p;k++)mul[k][i]=enc({k*vv[i][0],k*vv[i][1]});for(int j=0;j<n;j++){dot[i][j]=md(vv[i][0]*vv[j][0]+vv[i][1]*vv[j][1]);ad[i][j]=enc({vv[i][0]+vv[j][0],vv[i][1]+vv[j][1]});for(int k=1;k<n;k++)if(md(vv[i][0]*vv[k][0]+vv[i][1]*vv[k][1])==1&&md(vv[j][0]*vv[k][0]+vv[j][1]*vv[k][1])==1)sol2[i][j].push_back(k);}}}
void prepT(Ten t){for(int a=0;a<n;a++)for(int b=0;b<n;b++){Vec u{};for(int k=0;k<2;k++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)u[k]+=vv[a][i]*vv[b][j]*t[i+j+k];cov[a][b]=enc(u);}for(int a=0;a<n;a++)cube[a]=dot[cov[a][a]][a];}
int ev(int a,int b,int c){return dot[cov[a][b]][c];}
Ten transform(Ten t,int a,int b){Ten out{};int m[2][2]={{vv[a][0],vv[a][1]},{vv[b][0],vv[b][1]}};for(int k=0;k<4;k++){int i0=k>=3,i1=k>=2,i2=k>=1,z=0;for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int l=0;l<2;l++)z+=m[i0][i]*m[i1][j]*m[i2][l]*t[i+j+l];out[k]=md(z);}return out;}
vector<int> reps(){vector<char> seen(n*n);vector<int> out;for(int r=0;r<n*n;r++)if(!seen[r]){out.push_back(r);int count=0;for(int a=1;a<n;a++)for(int b=1;b<n;b++)if(md(vv[a][0]*vv[b][1]-vv[a][1]*vv[b][0])){int t=encT(transform(dec(r),a,b));if(!seen[t])seen[t]=true,count++;}cout<<"ORBIT "<<r<<' '<<count<<endl;}return out;}
template<int N>struct Lin{int a[N][N+1]{};bool used[N]{};int rank=0;bool put(array<int,N+1>w){for(int j=0;j<N;j++){w[j]=md(w[j]);if(!w[j])continue;if(used[j]){int z=w[j];for(int k=j;k<=N;k++)w[k]=md(w[k]-z*a[j][k]);}else{int z=inv[w[j]];for(int k=j;k<=N;k++)a[j][k]=md(w[k]*z);used[j]=true;rank++;return true;}}return md(w[N])==0;}};
template<int N>vector<array<int,N>> solutions(const Lin<N>&l){vector<int>free;for(int j=0;j<N;j++)if(!l.used[j])free.push_back(j);long long count=1;for(int j:free)count*=p;vector<array<int,N>>out;for(long long c=0;c<count;c++){array<int,N>x{};long long z=c;for(int j:free)x[j]=z%p,z/=p;for(int j=N-1;j>=0;j--)if(l.used[j]){int s=l.a[j][N];for(int k=j+1;k<N;k++)s-=l.a[j][k]*x[k];x[j]=md(s);}out.push_back(x);}return out;}
int t[3],h[12];struct Off{Pair q[3];Lin<4> ld;};
bool diffs(Off& o){for(int x=0;x<3;x++)for(int r=0;r<3;r++)if(r!=x){int z=3-x-r;for(int i=0;i<2;i++){int v=o.q[x][i],w=o.q[x][i^1];array<int,5> eq{};for(int k=0;k<2;k++){if(r)eq[(r-1)*2+k]+=vv[v][k];if(x)eq[(x-1)*2+k]-=vv[v][k];}eq[4]=t[r]-t[x]-t[r]*ev(o.q[z][0],o.q[z][1],w);if(!o.ld.put(eq))return false;}}return true;}
vector<pair<int,int>> stab;
int act(pair<int,int> m,int v){return ad[mul[vv[v][0]][m.first]][mul[vv[v][1]][m.second]];}
void prepStab(Ten c){stab.clear();if(p<=7){stab.push_back({1,p});return;}for(int a=1;a<n;a++)for(int b=1;b<n;b++)if(md(vv[a][0]*vv[b][1]-vv[a][1]*vv[b][0])&&transform(c,a,b)==c)stab.push_back({a,b});assert(!stab.empty());}
bool representative(int a,int b,const vector<pair<int,int>>& group){for(auto m:group){int x=act(m,a),y=act(m,b);if(x>y)swap(x,y);if(make_pair(x,y)<make_pair(a,b))return false;}return true;}
vector<Off> getOff(){vector<Off> out;long long all=0;for(int a0=1;a0<n;a0++)for(int a1=a0;a1<n;a1++){if(!representative(a0,a1,stab))continue;vector<pair<int,int>> rem;for(auto m:stab){int x=act(m,a0),y=act(m,a1);if(x>y)swap(x,y);if(x==a0&&y==a1)rem.push_back(m);}for(int b0=1;b0<n;b0++)for(int b1=b0;b1<n;b1++){if(!representative(b0,b1,rem))continue;int c00=cov[a0][b0],c01=cov[a1][b1],c10=cov[a0][b1],c11=cov[a1][b0];for(int c0:sol2[c00][c01])for(int c1:sol2[c10][c11]){all++;Off o{{{a0,a1},{b0,b1},{c0,c1}}, {}};if(diffs(o))out.push_back(o);}}}cout<<"OFF "<<all<<" diffs "<<out.size()<<endl;return out;}
using Row=array<int,4>;using Tuple=array<Row,3>;using Bform=array<int,3>;
int bcov[MAX],Bval[MAX][MAX];
void prepB(Bform b){for(int a=0;a<n;a++){bcov[a]=enc({vv[a][0]*b[0]+vv[a][1]*b[1],vv[a][0]*b[1]+vv[a][1]*b[2]});for(int z=0;z<n;z++)Bval[a][z]=dot[bcov[a]][z];}}
vector<Bform> repsB(Ten c){vector<char> seen(n*p);vector<Bform>out;for(int j=0;j<n*p;j++)if(!seen[j]){Bform b={j%p,j/p%p,j/n};out.push_back(b);for(int a=0;a<n;a++){int z=0,k=1;for(int i=0;i<3;i++){z+=k*md(b[i]+vv[a][0]*c[i]+vv[a][1]*c[i+1]);k*=p;}seen[z]=true;}}return out;}
using Support=vector<vector<Pair>>;
Support support(const Off&o,int x){int a=o.q[x][0],b=o.q[x][1],r=(x+1)%3,z=(x+2)%3;int l=cov[a][b],q=cov[o.q[r][0]][o.q[r][1]],s=cov[o.q[z][0]][o.q[z][1]];int e=h[4*x+2],f=h[4*x+3],bx=Bval[a][b],br=Bval[o.q[r][0]][o.q[r][1]],bz=Bval[o.q[z][0]][o.q[z][1]];
 Lin<4>L;auto eq=[&](int i,int c,int j,int d,int rhs){array<int,5>w{};for(int k=0;k<2;k++){w[2*i+k]+=vv[c][k];w[2*j+k]+=vv[d][k];}w[4]=rhs;return L.put(w);};Support out(n);if(!eq(0,l,0,0,1-e*bx)||!eq(1,l,0,0,1-f*bx)||!eq(0,q,1,s,1-e*br-f*bz)||!eq(0,s,1,q,1-e*bz-f*br))return out;
 for(auto&v:solutions(L)){int j=enc({v[0],v[1]}),k=enc({v[2],v[3]});int ff=mul[md(t[x])][ad[cov[j][k]][ad[mul[md(f)][bcov[j]]][mul[md(e)][bcov[k]]]]];out[ff].push_back({j,k});}return out;
}
vector<vector<array<int,3>>> classes;vector<array<int,12>> maskSigns;vector<Pair> good[12];
void initCode(){int dual[16]{};for(int w=0;w<16;w++)for(int j=0;j<12;j++)if(__builtin_parity(w&(j+4)))dual[w]|=1<<j;map<int,vector<array<int,3>>>cl;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),c=m;for(int d:dual)c=min(c,m^d);cl[c].push_back({i,j,k});if(i/4==j/4&&j/4==k/4||((i+4)^(j+4)^(k+4))==0){good[i].push_back({j,k});good[j].push_back({i,k});good[k].push_back({i,j});}}for(auto&kv:cl)classes.push_back(kv.second);assert(classes.size()==116);for(int g=0;g<12;g++)assert(good[g].size()==7);for(int m=0;m<4096;m++){int x=0;array<int,12>s{};for(int j=0;j<12;j++){if(m>>j&1)x^=j+4;s[j]=m>>j&1?-1:1;}if(!x)maskSigns.push_back(s);}assert(maskSigns.size()==256);}
int uix(int i){assert(h[i]);return (i/4)*2+i%4-2;}
long long combo=0,crossPass=0,topPass=0,outlierPass=0,centerPass=0,bcases=0;int maxNull=0;set<array<int,12>> survivors;
void addx(array<int,10>&eq,const array<int,12>&x,int i,int k){if(h[i])eq[uix(i)]+=k;else eq[9]-=k*x[i];}
int baseT(const array<int,12>&w,int i,int j,int k){return ev(w[i],w[j],w[k])+h[i]*Bval[w[j]][w[k]]+h[j]*Bval[w[i]][w[k]]+h[k]*Bval[w[i]][w[j]];}
int det(int a,int b){return md(vv[a][0]*vv[b][1]-vv[a][1]*vv[b][0]);}
int outlier(const array<int,12>&w){int marks=0;for(int g=0;g<12;g++)if(h[g]){int l=0;bool bad=false;for(auto [i,j]:good[g]){assert(h[i]*h[j]==0);int c=ad[cov[w[i]][w[j]]][ad[mul[md(h[i])][bcov[w[j]]]][mul[md(h[j])][bcov[w[i]]]]];if(c){if(l&&det(l,c)){bad=true;break;}l=c;}}if(bad)continue;if(l){int s=enc({-vv[l][1],vv[l][0]});if(!det(s,w[4*(g/4)])||!det(s,w[4*(g/4)+1]))continue;}marks|=1<<g;}return marks;}
void extend(const Tuple&w0,array<int,3>ls){array<int,12>w{},x{};for(int i=0;i<12;i++){w[i]=w0[i/4][i%4];if(!h[i])x[i]=md(t[i/4]-dot[ls[i/4]][w[i]]);}combo++;
 // G2 with two support, one off; all K terms involve only known K_off.
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){int k=8+(i^j),b=4+j;int s=baseT(w,i,b,k)+x[i]*h[b]*h[k]+x[b]*h[i]*h[k]+x[k]*h[i]*h[b];if(md(s)!=1)return;}crossPass++;
 Lin<9>lin;
 for(auto&cl:classes){array<int,10>eq{};eq[9]=1;for(auto tri:cl){auto [i,j,k]=tri;eq[9]-=baseT(w,i,j,k);addx(eq,x,i,h[j]*h[k]);addx(eq,x,j,h[i]*h[k]);addx(eq,x,k,h[i]*h[j]);}if(!lin.put(eq))return;}topPass++;
 int marks=outlier(w);if(!marks)return;outlierPass++;
 // T(good)=1, so cubic-leading centered polynomial has exceptional value 96.
 for(int m=0;m<256;m++){auto&s=maskSigns[m];int r=0,z=0,u=0;for(int i=0;i<12;i++){r+=s[i]*h[i];z=ad[z][mul[md(s[i])][w[i]]];if(!h[i])u+=s[i]*x[i];}r=md(inv[2]*r);z=mul[inv[2]][z];int a=md(3*(r*r-1));array<int,10>eq{};eq[9]=(m==0?96:m==255?-96:0)-a*inv[2]*u-3*r*Bval[z][z]-cube[z];for(int i=0;i<12;i++)if(h[i])eq[uix(i)]=a*inv[2]*s[i];eq[6]=r;eq[7]=vv[z][0];eq[8]=vv[z][1];if(!lin.put(eq))return;}centerPass++;maxNull=max(maxNull,9-lin.rank);
 cout<<"SURV marks="<<marks<<" w";for(int a:w)cout<<' '<<a;cout<<" Koff";for(int i=0;i<12;i++)if(!h[i])cout<<' '<<x[i];cout<<" signs";for(int i=0;i<12;i++)if(h[i])cout<<' '<<h[i];cout<<" null="<<9-lin.rank<<endl;
}
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):7;n=p*p;assert(n<=MAX&&p>=5);for(int d=2;d*d<=p;d++)assert(p%d);prep();initCode();for(int root:reps())if(root&&(argc<=2||root==atoi(argv[2]))){auto start=chrono::steady_clock::now();auto c=dec(root);prepT(c);prepStab(c);auto bs=repsB(c);for(int tp=0;tp<2;tp++){if(argc>3&&tp!=atoi(argv[3]))continue;t[0]=1;t[1]=t[2]=tp?-1:1;auto off=getOff();cout<<"FORM "<<root<<" t "<<tp<<" off "<<off.size()<<" B "<<bs.size()<<endl;for(int pattern=0;pattern<4;pattern++){h[2]=h[3]=1;for(int r=1;r<3;r++){h[4*r+2]=((pattern>>(r-1))&1)?-1:1;h[4*r+3]=t[r]*h[4*r+2];}combo=crossPass=topPass=outlierPass=centerPass=bcases=0;maxNull=0;for(auto&b:bs){prepB(b);for(auto&o:off){auto ds=solutions(o.ld);auto aa=support(o,0),bb=support(o,1),cc=support(o,2);bcases++;for(auto&d:ds){int db=enc({d[0],d[1]}),dc=enc({d[2],d[3]});for(int l=0;l<n;l++){int lb=ad[l][db],lc=ad[l][dc];for(auto&p:aa[l])for(auto&q:bb[lb])for(auto&r:cc[lc]){Tuple w={Row{o.q[0][0],o.q[0][1],p[0],p[1]},Row{o.q[1][0],o.q[1][1],q[0],q[1]},Row{o.q[2][0],o.q[2][1],r[0],r[1]}};extend(w,{l,lb,lc});}}}}}cout<<"DONE "<<root<<" t "<<tp<<" sign "<<pattern<<" bcases "<<bcases<<" combo "<<combo<<" cross "<<crossPass<<" top "<<topPass<<" outlier "<<outlierPass<<" centered "<<centerPass<<" null "<<maxNull<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}}}
