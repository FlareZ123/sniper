#include "sp4_agent28.hpp"
uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
void printvec(const vector<int>&v){cout<<v.size();for(int x:v)cout<<' '<<x;cout<<'\n';}
int main(int argc,char**argv){SP4 G(3);int n=G.g.size(),K=600,e=G.idx(G.e());auto h=G.H();vector<int> H;for(Key x:h)H.push_back(G.idx(x));for(int x=0;x<n;++x)assert(G.prod(x,G.inv[x])==e);vector<array<int,6>> blocks;vector<char> seen(n);for(int x=0;x<n;++x)if(!seen[x]){array<int,6> b;for(int i=0;i<6;++i){b[i]=G.prod(x,H[i]);assert(!seen[b[i]]);seen[b[i]]=1;}blocks.push_back(b);}
 vector<int> bl(blocks.size()),order(n);iota(bl.begin(),bl.end(),0);iota(order.begin(),order.end(),0);vector<int>B2={e,H[3]},B3={e,H[2],H[4]};
 auto diff=[&](const vector<int>&a){vector<char>hit(n);for(int x:a)for(int y:a)hit[G.prod(G.inv[x],y)]=1;vector<int>D;for(int x=0;x<n;++x)if(hit[x])D.push_back(x);return D;};
 auto greedy=[&](const vector<int>&D,const vector<int>&start){vector<char>hit(n);vector<int>b;auto add=[&](int x){b.push_back(x);for(int y:D)hit[G.prod(y,x)]=1;};for(int x:start){if(hit[x])return vector<int>();add(x);}for(int x:order)if(!hit[x])add(x);return b;};
 auto mk=[&](int k,mt19937_64&rng,bool local){vector<int>a;if(!local){shuffle(order.begin(),order.end(),rng);a.assign(order.begin(),order.begin()+k);}else{shuffle(bl.begin(),bl.end(),rng);for(int i=0;i<(k+1)/2;++i){auto&b=blocks[bl[i]];int j=rng()%6;a.push_back(b[j]);if((int)a.size()<k)a.push_back(b[(j+1)%6]);}}return a;};
 int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):K;int mx=0;
 for(int k=lo;k<=hi;++k){bool ok=false;mt19937_64 rng(mix(123456789ULL+k));for(int trial=0;trial<1000&&!ok;++trial){auto a=mk(k,rng,trial%3!=2||k==K);auto D=diff(a);if((int)D.size()==n)continue;shuffle(order.begin(),order.end(),rng);auto b=greedy(D,B2);if(k==K&&b.size()!=2)continue;auto c=greedy(D,B3);if(k<K&&(b.empty()||c.empty()||b.size()==c.size())){b=greedy(D,{});for(int j=0;j<10;++j){shuffle(order.begin(),order.end(),rng);c=greedy(D,{});if(c.size()!=b.size())break;}}
 if(!b.empty()&&!c.empty()&&b.size()!=c.size()){if(k==K)assert(b==B2&&c.size()>=3);cout<<k<<' '<<trial<<'\n';printvec(a);printvec(b);printvec(c);ok=true;mx=max(mx,trial);}}
 if(!ok){cerr<<"FAIL k="<<k<<'\n';return 1;}if(k%100==0)cerr<<"PASS through "<<k<<" maxtrial="<<mx<<'\n';}
 cerr<<"PASS range "<<lo<<".."<<hi<<" maxtrial="<<mx<<'\n';}
