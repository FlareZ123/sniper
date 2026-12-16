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
int main(int argc,char**argv){auto ps=polys();if(argc==1){for(int p:ps)cout<<p<<" ";cout<<"\n";return 0;}int p=atoi(argv[1]);assert(find(ps.begin(),ps.end(),p)!=ps.end());Mat A=comp(p);vector<Mat> powers{ident()};for(int i=1;i<7;i++)powers.push_back(mul(powers.back(),A));auto sc=span(powers);set<Mat> bs;for(Mat B:sc)if(good3(A,B))bs.insert(min({B,B^ident(),B^A,B^ident()^A}));assert(bs.size()==31);int heads=0,direct=0,residual=0,wins=0,zeros=0,maxdim=0;map<pair<int,int>,int> counts;for(Mat S:bs)for(int v=1;v<128;v++){Mat B=S^r1(1,v);if(!good3(A,B))continue;heads++;auto es=equations(A,B);auto red=reduce(es);int rank=0,l=0;for(int i=0;i<NUM;i++)if(red[i].any()){rank++;if(i<N)l++;}counts[{rank,l}]++;auto ks=linearKernel(red);assert(ks.size()==N-l);maxdim=max(maxdim,(int)ks.size());if(l==46){assert(span(ks).size()==8);set<Mat>x,y;for(Mat m:span(ks))x.insert(m);for(Mat m:span({ident(),A,B}))y.insert(m);assert(x==y);direct++;continue;}
 residual++;if(ks.size()>20){cout<<"LARGE "<<p<<" "<<A<<" "<<B<<" "<<S<<" "<<v<<" dim "<<ks.size()<<"\n";wins++;continue;}int z=0,w=0;for(Mat C:span(ks)){bool ok=true;for(auto&r:red)if(r.any()&&eval(r,C)){ok=false;break;}if(!ok)continue;z++;if(valid(A,B,C)){w++;cout<<"WITNESS "<<p<<" "<<A<<" "<<B<<" "<<C<<"\n";}}wins+=w;zeros+=z;assert(z>=8);}
 cout<<"POLY "<<p<<" heads "<<heads<<" direct "<<direct<<" residual "<<residual<<" maxdim "<<maxdim<<" quadratic_zero_residual "<<zeros<<" wins "<<wins;for(auto [k,c]:counts)cout<<" ("<<k.first<<","<<k.second<<")="<<c;cout<<"\n";}
