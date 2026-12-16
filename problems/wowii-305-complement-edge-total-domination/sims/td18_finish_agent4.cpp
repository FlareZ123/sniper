#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using LL=long long;constexpr int n=18,L=8,ALL=(1<<n)-1;int pc(U x){return __builtin_popcount(x);}int ix[8][8],ci[8][8];U EB[18][18];vector<U> ss;
struct Deg{U m;int need;};struct Cap{vector<U> ms;int cap;};
struct Solver{vector<Deg> deg;vector<vector<U>> pos,neg;vector<Cap> caps;LL nodes=0;U sol=0;bool bad=0;
 bool solve(U P,U A){nodes++;while(true){U oldP=P,oldA=A;bool alldone=1;
  for(auto [m,k]:deg){int got=pc(m&P),left=pc(m&~(P|A));if(got>=k)continue;alldone=0;if(got+left<k)return 0;if(got+left==k)P|=m&~A;}
  for(const auto&v:pos){bool yes=0;U must=~0u;int options=0;for(U m:v){if(!(m&~P)){yes=1;break;}if(!(m&A)){must&=m;options++;}}if(yes)continue;alldone=0;if(!options)return 0;P|=must;}
  for(const auto&v:neg){int options=0;U mlast=0;bool yes=0;for(U m:v){if(!(m&~A)){yes=1;break;}if(!(m&P)){options++;mlast=m;}}if(yes)continue;if(!options)return 0;if(options==1)A|=mlast;}
  for(const auto&c:caps){int hits=0;U rest=0;for(U m:c.ms){if(m&P)hits++;else rest|=m;}if(hits>c.cap)return 0;if(hits==c.cap)A|=rest;}
  if(P&A)return 0;if(alldone){sol=P;return 1;}if(oldP==P&&oldA==A)break;
 }
 // Branch on a variable in the tightest currently unsatisfied positive constraint.
 U opt=0;int best=10000;
 for(auto [m,k]:deg){int got=pc(m&P);if(got>=k)continue;U left=m&~(P|A);int z=pc(left)-(k-got)+1;if(z<best){best=z;opt=left;}}
 for(const auto&v:pos){bool yes=0;int z=0;U opts=0;for(U m:v){if(!(m&~P)){yes=1;break;}if(!(m&A)){z++;opts|=m&~P;}}if(!yes&&z<best){best=z;opt=opts;}}
 if(!opt)return 0;int bestscore=-1;U bit=0;for(U z=opt;z;z&=z-1){U b=z&-z;int score=0;for(auto [m,k]:deg)if((m&b)&&pc(m&P)<k)score+=2;for(const auto&v:pos){bool yes=0;int hits=0;for(U m:v){if(!(m&~P)){yes=1;break;}if(!(m&A)&&(m&b))hits++;}if(!yes)score+=hits;}if(score>bestscore){bestscore=score;bit=b;}}
 return solve(P|bit,A)||solve(P,A|bit);
 }
};
void minimal(vector<U>&v){sort(v.begin(),v.end(),[](U a,U b){int x=pc(a),y=pc(b);return x!=y?x<y:a<b;});vector<U>w;for(U m:v){bool red=0;for(U z:w)if((m&z)==z){red=1;break;}if(!red)w.push_back(m);}sort(w.begin(),w.end());v.swap(w);}
LL total=0,nodes=0,witnesses=0,basebad=0;bool eval(U emask,array<int,8> masks){U N[n]{};auto edge=[&](int a,int b){N[a]|=1u<<b;N[b]|=1u<<a;};edge(0,1);for(int z=0;z<4;z++){edge(0,2+z);edge(1,6+z);}for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)if(emask>>ci[a][b]&1)edge(10+a,10+b);for(int a=0;a<8;a++)for(int b=0;b<8;b++)if(masks[a]>>b&1)edge(2+a,10+b);
 Solver s;for(int a=2;a<10;a++){U m=0;for(int b=2;b<10;b++)m|=EB[a][b];s.deg.push_back({m,max(0,5-pc(N[a]))});}
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
  if(!(N[a]>>b&1)&&!(N[a]&N[b])){vector<U> opts;if(EB[a][b])opts.push_back(EB[a][b]);for(int x=0;x<n;x++)if(x!=a&&x!=b){bool fa=N[a]>>x&1,fb=N[b]>>x&1;U ea=EB[a][x],eb=EB[b][x];if((fa||ea)&&(fb||eb)){U m=(fa?0:ea)|(fb?0:eb);opts.push_back(m);}}if(opts.empty()){basebad++;return 0;}minimal(opts);if(opts.front())s.pos.push_back(move(opts));}
  U cov=N[a]|N[b];int cap=10-pc(cov);if(cap<0){basebad++;return 0;}vector<U> ms;for(int x=2;x<10;x++)if(!(cov>>x&1)){U m=EB[a][x]|EB[b][x];if(m)ms.push_back(m);}if(cap<(int)ms.size())s.caps.push_back({move(ms),cap});
 }
 for(U S:ss){U cov=0;for(U z=S;z;z&=z-1)cov|=N[__builtin_ctz(z)];U R=ALL^cov;if(R&~(255u<<2))continue;if(!R){basebad++;return 0;}vector<U> ms;bool impossible=0;for(U z=R;z;z&=z-1){int a=__builtin_ctz(z);U m=0;for(U y=S&(255u<<2);y;y&=y-1)m|=EB[a][__builtin_ctz(y)];if(!m){impossible=1;break;}ms.push_back(m);}if(impossible)continue;minimal(ms);s.neg.push_back(move(ms));}
 sort(s.neg.begin(),s.neg.end());s.neg.erase(unique(s.neg.begin(),s.neg.end()),s.neg.end());sort(s.pos.begin(),s.pos.end());s.pos.erase(unique(s.pos.begin(),s.pos.end()),s.pos.end());bool yes=s.solve(0,0);nodes+=s.nodes;if(yes){witnesses++;for(int a=2;a<10;a++)for(int b=a+1;b<10;b++)if(s.sol&EB[a][b])edge(a,b);for(int a=0;a<n;a++){if(pc(N[a])<5)abort();for(int b=a+1;b<n;b++)if(!(N[a]>>b&1)&&!(N[a]&N[b]))abort();}for(U S:ss){U cov=0;for(U z=S;z;z&=z-1)cov|=N[__builtin_ctz(z)];if(cov==ALL)abort();}printf("WITNESS:");for(U x:N)printf(" %u",x);puts("");fflush(stdout);return 1;}return 0;}
int main(){int k=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){ci[i][j]=ci[j][i]=ix[i][j]=ix[j][i]=k;EB[i+2][j+2]=EB[j+2][i+2]=1u<<k++;}for(U s=0;s<=ALL;s++)if(pc(s)==5)ss.push_back(s);string word;U mask;array<int,8>ms;while(cin>>word>>mask){for(int&x:ms)cin>>x;total++;if(eval(mask,ms))break;if(total%1000==0){printf("patterns %lld nodes %lld basebad %lld witnesses %lld\n",total,nodes,basebad,witnesses);fflush(stdout);}}printf("patterns %lld nodes %lld basebad %lld witnesses %lld\n",total,nodes,basebad,witnesses);}
