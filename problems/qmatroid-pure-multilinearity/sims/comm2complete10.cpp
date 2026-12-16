#define main moment_main
#include "moment10.cpp"
#undef main
#include <map>
int deg(int x){return x?31-__builtin_clz(x):-1;}
int rem(int a,int b){while(deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
vector<int> polys(){vector<int> v;for(int p=129;p<256;p+=2){bool ok=true;for(int d=1;d<=3;d++)for(int q=1<<d;q<1<<(d+1);q++)if(!rem(p,q))ok=false;if(ok)v.push_back(p);}assert(v.size()==18);return v;}
Mat r1(int u,int v){Mat b=0;for(int j=0;j<7;j++)if(v>>j&1)b|=Mat(u)<<(7*j);return b;}
bool good3(Mat A,Mat B){for(int w=1;w<128;w++){int a=act(A,w),b=act(B,w);if(b==0||b==w||b==a||b==(w^a))return false;}return true;}
vector<Mat> linearKernel(const vector<Poly>&bs){vector<Mat> ks;for(int f=0;f<N;f++)if(bs[f].none()){Mat x=Mat(1)<<f;for(int i=0;i<N;i++)if(bs[i].any()){bool v=false;for(int j=0;j<i;j++)if(bs[i][j]&&(x>>j&1))v=!v;if(v)x|=Mat(1)<<i;}ks.push_back(x);}for(Mat x:ks)for(int i=0;i<N;i++)if(bs[i].any())assert(!eval(bs[i],x));return ks;}
struct AdInverse{
 array<Mat,49> image{},pre{};
 AdInverse(Mat A){int r=0;for(int i=0;i<49;i++){Mat x=Mat(1)<<i,z=mul(A,x)^mul(x,A);for(int j=48;j>=0;j--)if(z>>j&1){if(image[j]){z^=image[j];x^=pre[j];}else{image[j]=z;pre[j]=x;r++;break;}}}assert(r==42);}
 Mat solve(Mat z)const{Mat x=0;for(int j=48;j>=0;j--)if(z>>j&1){assert(image[j]);z^=image[j];x^=pre[j];}assert(z==0);return x;}
};
int main(int argc,char**argv){auto ps=polys();if(argc==1){for(int p:ps)cout<<p<<" ";cout<<"\n";return 0;}int p=atoi(argv[1]);assert(find(ps.begin(),ps.end(),p)!=ps.end());Mat A=comp(p),I=ident();vector<Mat> powers{I};for(int i=1;i<7;i++)powers.push_back(mul(powers.back(),A));auto f=span(powers);assert(f.size()==128);for(int x=0;x<128;x++)assert(act(f[x],1)==x);array<int,128> inv{};for(int x=1;x<128;x++)for(int y=1;y<128;y++)if(act(f[x],y)==1)inv[x]=y;vector<int> reps;for(int b=2;b<128;b++){int bi=inv[b],ci=inv[b^1];assert(bi&&ci);int a=act(f[b],ci),c=act(f[b^1],bi);if(b==min({b,b^1,bi,ci,a,c}))reps.push_back(b);}assert(reps.size()==21);vector<Mat> shifts;for(Mat x:f)if(x==min({x,x^I,x^A,x^I^A}))shifts.push_back(x);assert(shifts.size()==32);AdInverse ai(A);int heads=0,direct=0,residual=0,wins=0,zeros=0,maxdim=0;map<pair<int,int>,int> counts;ofstream exceptions("comm2-exceptions-"+to_string(p)+".txt");
 for(int b:reps)for(int m=1;m<128;m++){int l=0;for(int j=0;j<7;j++)if(__builtin_parity(m&act(f[b],1<<j)))l|=1<<j;assert(l!=m&&l);Mat R=r1(1,l)^r1(b,m);Mat B0=ai.solve(R);assert((mul(A,B0)^mul(B0,A))==R);for(Mat S:shifts){Mat B=B0^S;if(!good3(A,B))continue;heads++;auto es=equations(A,B);auto red=reduce(es);int rank=0,lr=0;for(int i=0;i<NUM;i++)if(red[i].any()){rank++;if(i<N)lr++;}counts[{rank,lr}]++;auto ks=linearKernel(red);assert(ks.size()==N-lr);maxdim=max(maxdim,(int)ks.size());if(lr==46){direct++;continue;}residual++;exceptions<<A<<" "<<B<<" "<<b<<" "<<m<<" "<<rank<<" "<<lr<<"\n";if(ks.size()>20){cout<<"LARGE "<<p<<" "<<A<<" "<<B<<" dim "<<ks.size()<<"\n";wins++;continue;}int z=0,w=0;for(Mat C:span(ks)){bool ok=true;for(auto&r:red)if(r.any()&&eval(r,C)){ok=false;break;}if(!ok)continue;z++;if(valid(A,B,C)){w++;cout<<"WITNESS "<<p<<" "<<A<<" "<<B<<" "<<C<<"\n";}}wins+=w;zeros+=z;assert(z>=8);}}
 cout<<"POLY "<<p<<" heads "<<heads<<" direct "<<direct<<" residual "<<residual<<" maxdim "<<maxdim<<" quadratic_zero_residual "<<zeros<<" wins "<<wins;for(auto [k,c]:counts)cout<<" ("<<k.first<<","<<k.second<<")="<<c;cout<<"\n";}
