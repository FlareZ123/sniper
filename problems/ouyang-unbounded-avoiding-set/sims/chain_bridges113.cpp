#include <bits/stdc++.h>
using namespace std;
using U64=uint64_t;
struct Info { U64 parent; uint16_t cost; uint8_t symbol; };
struct Bridge {
 int r,Q,U; U64 full,mask=0,earlier[64]{}; vector<int>S{0}; string w; U64 start;
 Bridge(int r):r(r){Q=1;for(int j=0;j<r;j++){S.push_back(Q);Q*=3;}U=Q/3;if(2*U+3>64)throw runtime_error("mask too large");full=(1ull<<U)-1;for(int s:S)if(s){mask|=1ull<<(s-1);for(int t:S)if(t<s)earlier[s-1]|=1ull<<(s-t-1);}w="3";for(int j=0;j<r;j++){string t;for(char c:w){t+=c;t+="21";}w=t;}U64 a=0,d=0;for(int i=Q-U+1;i<=Q;i++){int c=w[i%Q]-'0';a=((a<<1)|(c&1))&full;d=((d<<1)|((c>>1)&1))&full;}start=pack(a,d,false,0);}
 U64 pack(U64 a,U64 d,bool seen,int res){return a|(d<<U)|(U64(seen)<<(2*U))|(U64(res)<<(2*U+1));}
 void unpack(U64 key,U64&a,U64&d,bool&seen,int&res){a=key&full;d=(key>>U)&full;seen=(key>>(2*U))&1;res=key>>(2*U+1);}
 bool legal(U64 a,U64 d,int c){if(!(c&1))return true;U64 h=d&mask;if(c==3)return h==0;if(!h)return true;if(h&(h-1))return false;return !(a&earlier[__builtin_ctzll(h)]);}
 void shift(U64&a,U64&d,int c){a=((a<<1)|(c&1))&full;d=((d<<1)|(c>>1))&full;}
 bool goal(U64 a,U64 d){if(!(a&d&1))return false;for(int i=1;i<=U;i++){int c=w[i]-'0';if(!legal(a,d,c))return false;shift(a,d,c);}return true;}
 string path(U64 k,unordered_map<U64,Info>&m){string s;while(k!=start){auto z=m.at(k);s+=char('0'+z.symbol);k=z.parent;}reverse(s.begin(),s.end());return s;}
 void check(string s,int cost,int res){int def=0;bool seen=false;for(char c:s){if(c=='0'){if(seen)def++;seen=true;}if(c=='3'){if(!seen)throw runtime_error("not dirty");seen=false;}}if(seen)throw runtime_error("not closed");if(int(s.size())+Q*def!=cost||cost%3!=res)throw runtime_error("bad cost");string cgap=w.substr(1)+"3",cycle=s;for(int i=0;i<def+1;i++)cycle+=cgap;int n=cycle.size(),sur=0;for(int i=0;i<n;i++){int c=cycle[i]-'0';sur+=(c&1)+(c>>1)-1;if(c&2){int e=0;for(int k:S)e+=(cycle[(i+k)%n]-'0')&1;if(e>1)throw runtime_error("right star");}if(c&1){int e=0;for(int k:S)e+=((cycle[(i+n-k)%n]-'0')>>1)&1;if(e>1)throw runtime_error("left star");}}if(sur!=1||n!=Q+cost)throw runtime_error("bad witness");cout<<"BRIDGE res="<<res<<" cost="<<cost<<" length="<<s.size()<<" extra="<<def<<" q="<<n<<" bridge="<<s<<" witness="<<cycle<<"\n"<<flush;}
};
int main(int argc,char**argv){if(argc<4){cerr<<"usage: bridges r cap extra [state-cap]\n";return 2;}int r=atoi(argv[1]),cap=atoi(argv[2]),extra=atoi(argv[3]);if(r<1||r>4||cap<0||cap>65535)return 2;size_t maxstates=argc>4?stoull(argv[4]):50000000;Bridge b(r);unordered_map<U64,Info>m;m.reserve(min(maxstates,size_t(4000000)));vector<vector<U64>>buckets(cap+1);m[b.start]={b.start,0,3};buckets[0].push_back(b.start);int best[3]={0,-1,-1};uint64_t done=0,edges=0;auto begin=chrono::steady_clock::now();for(int cost=0;cost<=cap;cost++){
 for(U64 key:buckets[cost]){auto it=m.find(key);if(it->second.cost!=cost)continue;done++;U64 a,d;bool seen;int res;b.unpack(key,a,d,seen,res);if(res&&best[res]<0&&!seen&&b.goal(a,d)){best[res]=cost;b.check(b.path(key,m),cost,res);if(best[1]>=0&&best[2]>=0){cout<<"COMPLETE first-goals both; settled="<<done<<" states="<<m.size()<<" transitions="<<edges<<"\n";return 0;}}
  for(int c=0;c<4;c++){if(c==3&&!seen)continue;if(c==0&&seen&&!extra)continue;if(!b.legal(a,d,c))continue;int nc=cost+1+(c==0&&seen?b.Q:0);if(nc>cap)continue;U64 aa=a,dd=d;b.shift(aa,dd,c);bool ss=c==0?true:c==3?false:seen;int rr=(res+1)%3;U64 k=b.pack(aa,dd,ss,rr);edges++;auto [j,ins]=m.try_emplace(k,Info{key,uint16_t(nc),uint8_t(c)});if(ins||j->second.cost>nc){if(!ins)j->second={key,uint16_t(nc),uint8_t(c)};buckets[nc].push_back(k);if(m.size()>maxstates){cerr<<"CAP states="<<m.size()<<" cost="<<cost<<" settled="<<done<<"\n";return 2;}}}
 }
 vector<U64>().swap(buckets[cost]);if(cost%10==0)cerr<<"cost="<<cost<<" states="<<m.size()<<" settled="<<done<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 cout<<"EXHAUSTED cap="<<cap<<" best1="<<best[1]<<" best2="<<best[2]<<" states="<<m.size()<<" settled="<<done<<" transitions="<<edges<<"\n";
}
