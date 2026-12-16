#define main field_main
#include "au_balanced_ternary64.cpp"
#undef main
#include <map>
using T4=array<int,4>; // y1*x1, y1*x2, y2*x1, y2*x2
using Vec3=array<int,3>; // traceless [[a,b],[c,-a]], Q=a^2+bc
using Lift=array<Vec3,4>;
int project(V z){return z[0]?mul(z[1],iv[z[0]]):K;}
V point(int s){return s==K?V{0,1}:V{1,s};}
int dot(V a,V b){return add(mul(a[0],b[0]),mul(a[1],b[1]));}
int qform(Vec3 c,V x){return add(add(mul(c[0],mul(x[0],x[0])),mul(c[1],mul(x[0],x[1]))),mul(c[2],mul(x[1],x[1])));}
int discr(Vec3 c){return sub(mul(c[1],c[1]),mul(c[0],c[2]));} // 4=1 in char 3
Vec3 normalize(Vec3 c){int k=c[0]?c[0]:c[1]?c[1]:c[2];if(k)for(int &x:c)x=mul(x,iv[k]);return c;}
struct Quad {Vec3 f; vector<V> roots; uint64_t rank1=0,split=0,anisotropic=0;};
Quad classify(const vector<int>&H,const vector<V>&X){Quad Q;set<Vec3> split;for(int a:H)for(int b:H)for(int c:H){Vec3 f={a,b,c};bool ok=true;for(V x:X){int z=qform(f,x);if(!z||powf(z,13)==1){ok=false;break;}}if(!ok)continue;int d=discr(f);if(!d)Q.rank1++;else if(powf(d,13)==1){Q.split++;split.insert(normalize(f));Q.f=f;}else Q.anisotropic++;}assert(Q.rank1==195&&Q.split==13&&Q.anisotropic==0&&split.size()==1);for(int s:H){V v=point(s);if(!qform(Q.f,v))Q.roots.push_back({ng[v[1]],v[0]});}if(!qform(Q.f,{0,1}))Q.roots.push_back({2,0});assert(Q.roots.size()==2);cout<<"quadratic rank1="<<Q.rank1<<" split="<<Q.split<<" anisotropic="<<Q.anisotropic<<" normalizedSplit=";for(int x:*split.begin())cout<<x<<",";cout<<" roots linear forms=";for(V x:Q.roots)cout<<x[0]<<","<<x[1]<<";";cout<<endl;return Q;}
Vec3 evalLift(const Lift& T,V x,V y){Vec3 v{};for(int i=0;i<2;i++)for(int j=0;j<2;j++){int d=mul(y[i],x[j]);for(int k=0;k<3;k++)v[k]=add(v[k],mul(d,T[2*i+j][k]));}return v;}
bool local(const Lift&T,const vector<V>&X,const vector<V>&Y){for(V x:X)for(V y:Y){auto v=evalLift(T,x,y);int d=add(mul(v[0],v[0]),mul(v[1],v[2]));if(!d||powf(d,13)==1)return false;}return true;}
// M=E f(x)g(y) + F h(x)j(y), E=E12, F=t E21.
Lift make(V f,V g,V h,V j,int t){Lift M{};for(int y=0;y<2;y++)for(int x=0;x<2;x++)M[2*y+x]={0,mul(f[x],g[y]),mul(t,mul(h[x],j[y]))};return M;}
bool singular(const Lift&T,const T4&z){int a[4][4];for(int i=0;i<2;i++)for(int j=0;j<2;j++){auto v=T[2*i+j];int s=z[2*i+j];a[2*i][2*j]=add(s,v[0]);a[2*i][2*j+1]=v[1];a[2*i+1][2*j]=v[2];a[2*i+1][2*j+1]=sub(s,v[0]);}for(int j=0;j<4;j++){int i=j;while(i<4&&!a[i][j])i++;if(i==4)return true;for(int k=j;k<4;k++)swap(a[i][k],a[j][k]);int d=iv[a[j][j]];for(int k=j;k<4;k++)a[j][k]=mul(d,a[j][k]);for(int i=j+1;i<4;i++){int d=a[i][j];for(int k=j;k<4;k++)a[i][k]=sub(a[i][k],mul(d,a[j][k]));}}return false;}
int main(){init();vector<int>H;for(int z=0;z<K;z++)if(powf(z,27)==z)H.push_back(z);assert(H.size()==27);auto b=basis1(H);auto S=topS(b[1],b[2]);set<int>xx,yy;for(V x:S)if(enc(x))xx.insert(project({ng[x[1]],x[0]}));for(auto bp:bottomPlanes()){int p=eval(bp.x,b),p2=eval(bp.y,b),r=mul(p2,iv[p]);yy.insert(project({sub(bp.y[1],mul(r,bp.x[1])),sub(bp.y[2],mul(r,bp.x[2]))}));}assert(xx.size()==13&&yy.size()==13);vector<V>X,Y;for(int x:xx)X.push_back(point(x));for(int y:yy)Y.push_back(point(y));auto QX=classify(H,X),QY=classify(H,Y);vector<V>formsX,formsY;for(int s:H){V z=point(s);bool goodX=true,goodY=true;for(V x:X)if(!dot(z,x))goodX=false;for(V y:Y)if(!dot(z,y))goodY=false;if(goodX)formsX.push_back(z);if(goodY)formsY.push_back(z);}V z={0,1};bool gx=true,gy=true;for(V x:X)if(!dot(z,x))gx=false;for(V y:Y)if(!dot(z,y))gy=false;if(gx)formsX.push_back(z);if(gy)formsY.push_back(z);assert(formsX.size()==15&&formsY.size()==15);
 // Generate scalar graph-shift subgroup and all 27 cosets in H^4.
 array<int,K> hi;hi.fill(-1);for(int i=0;i<27;i++)hi[H[i]]=i;auto encode=[&](T4 z){int r=0;for(int i=3;i>=0;i--){assert(hi[z[i]]>=0);r=r*27+hi[z[i]];}return r;};auto decode=[&](int r){T4 z;for(int i=0;i<4;i++){z[i]=H[r%27];r/=27;}return z;};vector<T4>G;set<int>gs;for(V x:S)for(V y:S){V a=vadd(y,sc(ng[b[1]],x));for(V z:S){V d=vadd(z,sc(ng[b[2]],x));T4 g={a[0],a[1],d[0],d[1]};G.push_back(g);assert(gs.insert(encode(g)).second);}}assert(G.size()==19683);vector<bool>seen(K2);vector<T4>rep;for(int i=0;i<K2;i++)if(!seen[i]){T4 r=decode(i);rep.push_back(r);for(T4 g:G){for(int j=0;j<4;j++)g[j]=add(g[j],r[j]);int k=encode(g);assert(!seen[k]);seen[k]=true;}}assert(rep.size()==27);
 uint64_t nT[4]={},nP[4]={},nG[4]={},wins=0,maxg[4]={};auto test=[&](Lift T,int kind){if(!local(T,X,Y))return;nT[kind]++;for(T4 r:rep){nP[kind]++;bool fail=false;uint64_t tests=0;for(T4 g:G){for(int j=0;j<4;j++)g[j]=add(g[j],r[j]);tests++;if(singular(T,g)){fail=true;break;}}nG[kind]+=tests;maxg[kind]=max(maxg[kind],tests);if(!fail){wins++;cout<<"WITNESS kind="<<kind<<" T=";for(auto v:T)for(int x:v)cout<<x<<",";cout<<" scalar=";for(int x:r)cout<<x<<",";cout<<endl;}}};
 for(int t:H)if(t){for(V g:formsY)test(make(QX.roots[0],g,QX.roots[1],g,t),0);for(V f:formsX)test(make(f,QY.roots[0],f,QY.roots[1],t),1);test(make(QX.roots[0],QY.roots[0],QX.roots[1],QY.roots[1],t),2);test(make(QX.roots[0],QY.roots[1],QX.roots[1],QY.roots[0],t),3);}
 for(int i=0;i<4;i++)cout<<"kind "<<i<<" traceless="<<nT[i]<<" scalarPairs="<<nP[i]<<" graphChecks="<<nG[i]<<" max="<<maxg[i]<<endl;cout<<"TOTAL wins="<<wins<<endl;}
