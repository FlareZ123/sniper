// Exact rational trapezoid lower barriers; floating search only supplies candidates.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <numeric>
#include <sstream>
#include <filesystem>
#include <string>
#include <vector>
using I=int64_t;using W=__int128_t;
constexpr I S=I(1)<<40;constexpr W S2=W(S)*S;
struct Skel{std::string name;std::vector<std::pair<int,int>> merges;std::vector<int> live;};
std::vector<Skel> skeletons(){std::vector<Skel> a={{"static",{},{}},{"binary_edge",{{1,2}},{}},{"binary_middle",{{2,2}},{}},{"triple",{{1,3}},{}},{"nested_edge",{{1,2},{1,2}},{}},{"nested_middle",{{2,2},{1,2}},{}},{"disjoint",{{1,2},{2,2}},{}}};for(auto& x:a){std::vector<int>b={0,1,2,3,4};for(auto [i,s]:x.merges){for(int j=i;j<i+s-1;j++)x.live.push_back(b[j]);b.erase(b.begin()+i,b.begin()+i+s-1);}std::sort(x.live.begin(),x.live.end());}return a;}
I ceilw(W n,W d){assert(n>=0&&d>0);W q=n/d+(n%d!=0);if(q>std::numeric_limits<I>::max())return std::numeric_limits<I>::max();return I(q);}
using VI=std::vector<I>;using VD=std::vector<double>;
template<class R>bool valid(const std::vector<R>&a,const std::vector<R>&b){for(int i=0;i<int(a.size());i++){if(!(a[i]>0))return false;if(i&&!(a[i]>b[i-1]))return false;if(i+1<int(a.size())&&!(a[i]>b[i]))return false;}return true;}
template<class R>void merge(std::vector<R>&a,std::vector<R>&b,int i,int s){R z=a[i];for(int j=i;j<i+s;j++)z=std::min(z,a[j]);for(int j=i;j<i+s-1;j++)z=std::min(z,b[j]);a[i]=z;a.erase(a.begin()+i+1,a.begin()+i+s);b.erase(b.begin()+i,b.begin()+i+s-1);}
W denom(const VI&a,const VI&b,int i){return W(a[i-1]-b[i-1])*(a[i+1]-b[i]);}
long long exact_steps=0,exact_calls=0;int max_exact_steps=0;
bool exact_epoch(VI&a,const VI&b,I rem,int rate){if(!valid(a,b))return false;if(!rem)return true;int n=a.size(),count=0;
 while(rem>0){if(++count>100000||!valid(a,b))return false;++exact_steps;I H=rem;
  for(int i=1;i<n-1;i++){I margin=std::min(a[i]-b[i-1],a[i]-b[i]);if(rem>=margin)return false;W d=denom(a,b,i);I h=I(W(margin)*d/(S2*rate));H=std::min(H,h);}if(H<1)return false;
  bool success=false;VI w(n),w1(n),dec0(n);
  for(int retry=0;retry<20&&H>0&&!success;retry++,H/=2){
   for(int i=1;i<n-1;i++)dec0[i]=ceilw(S2*H,denom(a,b,i));w=a;
   for(int k=0;k<60;k++){w1=a;for(int i=1;i<n-1;i++){I dec1=ceilw(S2*H,denom(w,b,i));W d=(W(dec0[i])+dec1+1)/2;if(d>=a[i]){w1[i]=0;break;}w1[i]=a[i]-I(d);}if(!valid(w1,b))break;if(w1==w){success=true;break;}w.swap(w1);}
   if(success){a=w;rem-=H;break;}
  }if(!success)return false;
 }max_exact_steps=std::max(max_exact_steps,count);return true;
}
bool exact_check(const Skel&s,const VI&bb,const VI&ll,int rate){++exact_calls;VI a(6,S),b(5);for(int i=0;i<int(s.live.size());i++)b[s.live[i]]=bb[i];
 for(int e=0;e<int(ll.size());e++){
  if(!valid(a,b))return false;
  if(e+1==int(ll.size())&&a.size()==4){ // final two types: product derivative -2, boundary exponents one
   if(W(a[1])*a[2]<=2*W(S)*ll[e])return false;return true;
  }
  if(!exact_epoch(a,b,ll[e],rate))return false;
  if(e<int(s.merges.size()))merge(a,b,s.merges[e].first,s.merges[e].second);
 }return true;
}
// Floating conservative trapezoid (no proof decisions). Terminate before tiny poles.
double den(const VD&a,const VD&b,int i){return (a[i-1]-b[i-1])*(a[i+1]-b[i]);}
bool approx_epoch(VD&a,const VD&b,double rem,double rate){if(!valid(a,b))return false;int n=a.size(),count=0;
 while(rem>1e-13){if(++count>5000||!valid(a,b))return false;double H=rem;for(int i=1;i<n-1;i++){double mar=std::min(a[i]-b[i-1],a[i]-b[i]);if(rem>=mar)return false;H=std::min(H,mar*den(a,b,i)/rate);}if(H<1e-14)return false;
  bool ok=false;VD w=a,w1=a,d0(n);for(int i=1;i<n-1;i++)d0[i]=H/den(a,b,i);
  for(int k=0;k<16;k++){w1=a;for(int i=1;i<n-1;i++)w1[i]=a[i]-.5*(d0[i]+H/den(w,b,i));if(!valid(w1,b))return false;double err=0;for(int i=1;i<n-1;i++)err=std::max(err,std::abs(w1[i]-w[i]));w.swap(w1);if(err<1e-11){ok=true;break;}}
  if(!ok)return false;a=w;rem-=H;
 }return true;
}
bool approx_check(const Skel&s,const VD&bb,const VD&ll,double scale=1,double rate=10){VD a(6,1),b(5,0);for(int i=0;i<int(s.live.size());i++)b[s.live[i]]=bb[i];for(int e=0;e<int(ll.size());e++){if(!valid(a,b))return false;
  if(e+1==int(ll.size())&&a.size()==4)return a[1]*a[2]>2*ll[e]*scale;
  if(!approx_epoch(a,b,ll[e]*scale,rate))return false;if(e<int(s.merges.size()))merge(a,b,s.merges[e].first,s.merges[e].second);
 }return true;}
VD tod(const VI&x){VD z;for(I a:x)z.push_back(double(a)/S);return z;}VI toi(const VD&x){VI z;for(double a:x)z.push_back(std::clamp<I>(llround(a*S),1,S-1));return z;}
// Candidate score: largest common calendar multiplier. Approximate, proof uses exact_check.
double score(const Skel&s,const VD&bb,const VD&l,double cap=1.5){double lo=0,hi=cap;for(int k=0;k<12;k++){double mid=(lo+hi)/2;if(approx_check(s,bb,l,mid,12))lo=mid;else hi=mid;}return lo;}
struct Opt{VD b;double value=-1;};
void consider(const Skel&s,const VD&l,VD b,Opt&best){for(double x:b)if(!(x>.002&&x<.998))return;double v=score(s,b,l);if(v>best.value){best={b,v};}}
Opt optimize(const Skel&s,const VD&l,const VI&warm,bool thorough){Opt best;int k=s.live.size();if(!k)return{{},score(s,{},l)};
 if(!warm.empty())consider(s,l,tod(warm),best);
 if(k==1){for(double b=.05;b<.98;b+=.08)consider(s,l,{b},best);}
 else {for(double b=.1;b<.95;b+=.15){consider(s,l,{b,b},best);if(thorough||best.value<.95)for(double c=.1;c<.95;c+=.15)consider(s,l,{b,c},best);}if(!warm.empty()){auto b=tod(warm);for(int j=0;j<k;j++)for(double d:{-.08,.08}){auto c=b;c[j]+=d;consider(s,l,c,best);}}}
 if(best.b.empty())return best;
 for(double step=.06;step>.00005;step*=.5){int moves=0;bool moved=true;while(moved&&moves++<12){double old=best.value;auto b=best.b;for(int i=0;i<k;i++)for(double d:{-step,step}){auto c=b;c[i]+=d;consider(s,l,c,best);}if(k==2)for(double d:{-step,step})for(double e:{-step,step}){auto c=b;c[0]+=d;c[1]+=e;consider(s,l,c,best);}moved=best.value>old;}}
 return best;}
struct Box{VI lo,hi,b;int depth;};
// total target Z/S: rectangular boxes for the first E epoch durations, last = Z-sum.
// A box intersecting the simplex is dominated by the coordinatewise upper calendar
// (hi_0,...,hi_(E-1), Z-sum lo), with hi_i clipped by the other lower bounds.
VI corner(const Box&x,I Z){I sum=std::accumulate(x.lo.begin(),x.lo.end(),I(0));VI l;for(int j=0;j<int(x.lo.size());j++)l.push_back(std::min(x.hi[j],Z-sum+x.lo[j]));l.push_back(Z-sum);return l;}

struct Leaf{Box x;VI b;int rate;};
void splitbox(Box x,std::vector<Box>&todo){int k=x.lo.size(),d=0;assert(k>0);for(int j=1;j<k;j++)if(x.hi[j]-x.lo[j]>x.hi[d]-x.lo[d])d=j;I mid=(x.lo[d]+x.hi[d])/2;assert(mid>x.lo[d]&&mid<x.hi[d]);Box y=x;y.lo[d]=mid;y.depth++;x.hi[d]=mid;x.depth++;todo.push_back(std::move(y));todo.push_back(std::move(x));}
std::vector<Leaf> readleaves(const std::string&file,int k,int live){std::vector<Leaf>ls;std::ifstream in(file);std::string line;while(std::getline(in,line)){std::istringstream ss(line);Leaf l;l.x.lo.resize(k);l.x.hi.resize(k);l.b.resize(live);if(!(ss>>l.x.depth))break;bool ok=true;for(auto&v:l.x.lo)if(!(ss>>v))ok=false;for(auto&v:l.x.hi)if(!(ss>>v))ok=false;for(auto&v:l.b)if(!(ss>>v))ok=false;if(!(ss>>l.rate))ok=false;std::string extra;if(ss>>extra)ok=false;if(!ok){assert(in.eof());break;}ls.push_back(l);}return ls;}
void printleaf(std::ostream&os,const Leaf&l){os<<l.x.depth;for(auto v:l.x.lo)os<<' '<<v;for(auto v:l.x.hi)os<<' '<<v;for(auto v:l.b)os<<' '<<v;os<<' '<<l.rate<<'\n';}
int main(int argc,char**argv){std::string name=argc>1?argv[1]:"disjoint";I num=argc>2?std::stoll(argv[2]):100,denomT=argc>3?std::stoll(argv[3]):427;I Z=ceilw(W(num)*S,denomT);int maxdepth=argc>4?std::stoi(argv[4]):28;std::string out=argc>5?argv[5]:"";std::string mode=argc>6?argv[6]:"new";double limit=argc>7?std::stod(argv[7]):12;auto ss=skeletons();auto it=std::find_if(ss.begin(),ss.end(),[&](auto&x){return x.name==name;});assert(it!=ss.end());Skel s=*it;int k=s.merges.size();std::vector<Box>todo{{VI(k,0),VI(k,Z),VI(s.live.size(),S/2),0}};long long leaves=0,skip=0,nodes=0;int md=0;auto start=std::chrono::steady_clock::now();VI last(s.live.size(),S/2);
 // The certificate is a list of terminal boxes in deterministic DFS order. A
 // verifier reconstructs the complete partition, checking every listed witness.
 std::vector<Leaf> old;if(mode=="resume"||mode=="verify")old=readleaves(out,k,s.live.size());
 size_t pos=0;while(pos<old.size()){assert(!todo.empty());Box x=std::move(todo.back());todo.pop_back();++nodes;I sum=std::accumulate(x.lo.begin(),x.lo.end(),I(0));if(sum>Z){++skip;continue;}md=std::max(md,x.depth);auto&v=old[pos];if(x.lo==v.x.lo&&x.hi==v.x.hi){assert(x.depth==v.x.depth);assert(v.rate>0);for(auto b:v.b)assert(0<b&&b<S);if(mode=="verify")assert(exact_check(s,v.b,corner(x,Z),v.rate));++pos;++leaves;last=v.b;continue;}assert(x.depth<maxdepth);for(int j=0;j<k;j++)assert(x.lo[j]<=v.x.lo[j]&&v.x.hi[j]<=x.hi[j]);splitbox(x,todo);}
 if(mode=="verify"){for(auto&x:todo)assert(std::accumulate(x.lo.begin(),x.lo.end(),I(0))>Z);std::cout<<"VERIFIED "<<name<<" target="<<num<<'/'<<denomT<<" leaves="<<leaves<<" nodes="<<nodes<<" maxdepth="<<md<<" exact_steps="<<exact_steps<<"\n";return 0;}
 std::ofstream os;if(!out.empty()){os.open(out);for(auto&v:old)printleaf(os,v);os.flush();}for(auto&x:todo)x.b=last;
 auto secs=[&](){return std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();};
 while(!todo.empty()){if(secs()>limit){std::cout<<"CHECKPOINT "<<name<<" leaves="<<leaves<<" pending="<<todo.size()<<" maxdepth="<<md<<" sec="<<secs()<<"\n";return 0;}
  Box x=std::move(todo.back());todo.pop_back();++nodes;I sum=std::accumulate(x.lo.begin(),x.lo.end(),I(0));if(sum>Z){++skip;continue;}md=std::max(md,x.depth);VI l=corner(x,Z);VI chosen=x.b;int used=0;for(int rate:{12,40,120})if(exact_check(s,chosen,l,rate)){used=rate;break;}
  if(!used&&chosen!=last){for(int rate:{12,40,120})if(exact_check(s,last,l,rate)){chosen=last;used=rate;break;}}
  if(!used){Opt p=optimize(s,tod(l),x.b,false);if(!p.b.empty()||s.live.empty())chosen=toi(p.b);if(p.value>.985){for(int rate:{20,60,180,600})if(exact_check(s,chosen,l,rate)){used=rate;break;}}
   if(!used&&x.depth>=18){Opt q=optimize(s,tod(l),chosen,true);if(!q.b.empty()||s.live.empty())chosen=toi(q.b);for(int rate:{60,180,600,1800})if(exact_check(s,chosen,l,rate)){used=rate;break;}}
  }
  if(used){++leaves;last=chosen;if(os){printleaf(os,{x,chosen,used});os.flush();}continue;}
  if(k==0||x.depth>=maxdepth){std::cerr<<"FAILED "<<name<<" depth "<<x.depth<<" calendar ";for(auto a:l)std::cerr<<double(a)/S<<' ';std::cerr<<" b ";for(auto a:chosen)std::cerr<<double(a)/S<<' ';std::cerr<<"\n";return 2;}
  x.b=chosen;splitbox(x,todo);
 }
 std::cout<<"PASS "<<name<<" total>="<<num<<'/'<<denomT<<" leaves="<<leaves<<" skipped="<<skip<<" nodes="<<nodes<<" maxdepth="<<md<<" exact_calls="<<exact_calls<<" exact_steps="<<exact_steps<<" max_epoch_steps="<<max_exact_steps<<" sec="<<secs()<<"\n";
}
