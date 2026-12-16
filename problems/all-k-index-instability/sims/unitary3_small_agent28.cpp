#include "unitary3_agent28.hpp"
#include <set>
uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
void printvec(const vector<int>&v){cout<<v.size();for(int x:v)cout<<' '<<x;cout<<'\n';}
int main(int argc,char**argv){int q=atoi(argv[1]);bool pg=atoi(argv[2]);U3 G(q,pg);int n=G.g.size(),e=G.e();for(int x=0;x<n;++x)assert(G.prod(x,G.iv[x])==e);int h=-1,t=-1,h2=-1;bool cyclic=false;
 for(int x=0;x<n;++x){int a=G.prod(x,x),b=G.prod(a,x);if(a!=e&&b!=e&&G.prod(b,b)==e){h=x;h2=a;t=b;cyclic=true;break;}}
 if(h<0){for(int x=0;x<n&&h<0;++x){int a=G.prod(x,x);if(a==e||x==e||G.prod(a,x)!=e)continue;for(int y=0;y<n;++y)if(y!=e&&G.prod(y,y)==e&&G.prod(G.prod(y,x),y)==a){h=x;h2=a;t=y;break;}}}
 if(argc==3){set<int>ord;for(int x=0;x<n;++x){int a=e,k=0;do{a=G.prod(a,x);++k;}while(a!=e);ord.insert(k);}cerr<<"n="<<n<<" orders";for(int k:ord)cerr<<' '<<k;cerr<<" C6="<<cyclic<<" h="<<h<<'\n';return 0;}
 assert(h>=0);vector<int> H={e,h,h2,t,G.prod(h,t),G.prod(h2,t)};assert(set<int>(H.begin(),H.end()).size()==6);vector<int>B2={e,t},B3=cyclic?vector<int>{e,h2,G.prod(h,t)}:vector<int>{e,h,h2}; // cyclic h^4=h*t
 vector<array<int,6>> blocks;vector<char>seen(n);for(int x=0;x<n;++x)if(!seen[x]){array<int,6>b;for(int i=0;i<6;++i){b[i]=G.prod(x,H[i]);assert(!seen[b[i]]);seen[b[i]]=1;}blocks.push_back(b);}
 vector<int> order(n),bl(blocks.size());iota(order.begin(),order.end(),0);iota(bl.begin(),bl.end(),0);auto mk=[&](int k,mt19937_64&rng,bool local){vector<int>a;if(!local){shuffle(order.begin(),order.end(),rng);a.assign(order.begin(),order.begin()+k);}else{shuffle(bl.begin(),bl.end(),rng);for(int i=0;i<(k+1)/2;++i){int x=blocks[bl[i]][rng()%6];a.push_back(x);if((int)a.size()<k)a.push_back(G.prod(x,cyclic?h:(rng()%2?H[4]:H[5])));}}return a;};
 int lo=atoi(argv[3]),hi=atoi(argv[4]);bool bridge=argc>5&&atoi(argv[5]);int mx=0;cerr<<"q="<<q<<" pg="<<pg<<" n="<<n<<" C6="<<cyclic<<'\n';
 for(int k=lo;k<=hi;++k){bool ext=bridge&&k==hi,ok=false;mt19937_64 rng(mix(uint64_t(n)*100000+k));for(int trial=0;trial<1000&&!ok;++trial){auto a=mk(k,rng,trial%3!=2||ext),D=G.diff(a);if(D.size()==G.g.size())continue;shuffle(order.begin(),order.end(),rng);auto b=G.greedy(D,B2,order);if(ext&&b.size()!=2)continue;auto c=G.greedy(D,B3,order);if(!ext&&(b.empty()||c.empty()||b.size()==c.size())){b=G.greedy(D,{},order);for(int j=0;j<12;++j){shuffle(order.begin(),order.end(),rng);c=G.greedy(D,{},order);if(c.size()!=b.size())break;}}
 if(!b.empty()&&!c.empty()&&b.size()!=c.size()){if(ext)assert(b==B2&&c.size()>=3);cout<<q<<' '<<pg<<' '<<k<<' '<<trial<<' '<<ext<<'\n';printvec(a);printvec(b);printvec(c);if(ext){printvec(B3);cout<<h<<' '<<t<<' '<<cyclic<<'\n';}ok=true;mx=max(mx,trial);}}
 if(!ok){cerr<<"FAIL k="<<k<<'\n';return 1;}if(k%100==0)cerr<<"PASS through "<<k<<" maxtrial="<<mx<<'\n';}
 cerr<<"PASS range "<<lo<<".."<<hi<<" maxtrial="<<mx<<'\n';}
