#define main orig_main
#include "projective7.cpp"
#undef main
using U64=uint64_t;
int dir[289][289];
U64 bit(int t){return U64(1)<<(3*t);}
int pop(int m){return __builtin_popcount((unsigned)m);}
U64 encode(const array<int,18>&e){U64 v=0;for(int t=0;t<18;t++)v+=e[t]*bit(t);return v;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){if(!md(a*d-b*c))continue;int f=a?a:b?b:c?c:d;if(f!=1)continue;array<int,18> p;for(int x=0;x<17;x++){int n=md(a*x+b),den=md(c*x+d);p[x]=den?md(n*inv[den]):17;}p[17]=c?md(a*inv[c]):17;pgl.push_back(p);}
assert(pgl.size()==4896);unordered_set<U64> allowed;allowed.reserve(4000000);ifstream f(argv[1]);int c,A;while(f>>c>>A){array<int,18> e{};for(int t=0;t<18;t++)if(A>>t&1)f>>e[t];for(auto&p:pgl){U64 v=0;for(int t=0;t<18;t++)if(e[t])v+=e[t]*bit(p[t]);allowed.insert(v);}}
cerr<<"allowed "<<allowed.size()<<"\n";
for(int a=0;a<289;a++)for(int b=0;b<289;b++)if(a!=b){int dx=md(a/17-b/17),dy=md(a%17-b%17);dir[a][b]=dx?dy*inv[dx]%17:17;}
auto reps=orbits(6);cerr<<"orbits "<<reps.size()<<"\n";
int idx=0;for(Mask K:reps){int id=idx++;if(argc>2&&stoi(argv[2])!=id)continue;U64 base=0;for(int t=0;t<18;t++)if(K>>t&1)base+=bit(t);long long visits[8]{},tests=0,local=0,infpass=0,goodcases=0;vector<int>P;array<int,7> masks{};array<U64,7> codes{};set<array<int,7>> full;
 auto dfs=[&](auto&&self,int start)->void{int n=P.size();visits[n]++;if(n==7){tests++;int good=0;for(int i=0;i<7;i++){int c=pop(masks[i]|K);if(c==12){good++;continue;}if(c>=7&&!allowed.count(codes[i]+base))return;}if(good>1)return;local++;int dirty=0;for(int t=0;t<18;t++)if(K>>t&1){array<int,18> e{};e[17]=5;for(int p:P){int b=t==17?p/17:md(p%17-t*(p/17));e[b]++;if(e[b]>5)return;}int c=0;for(int v:e)c+=v!=0;if(c<8)dirty++;if(c>=7&&!allowed.count(encode(e)))return;}if(dirty<2)return;infpass++;goodcases+=good;array<int,7> arr;copy(P.begin(),P.end(),arr.begin());sort(arr.begin(),arr.end());full.insert(arr);return;}
 for(int x=start;x<289;x++){if(x==P[1])continue;int good=0,m=0;U64 code=0;int roots[7];bool ok=true;for(int i=0;i<n;i++){int t=dir[x][P[i]];roots[i]=t;m|=1<<t;code+=bit(t);if(((codes[i]>>(3*t))&7)+((K>>t)&1)>=5){ok=false;break;}int newm=masks[i]|1<<t;int off=pop(newm&~K);if(off>2){if((newm&K)||pop(newm)!=n){ok=false;break;}good++;if(good>1){ok=false;break;}}}if(!ok)continue;int off=pop(m&~K);if(off>2){if((m&K)||pop(m)!=n)continue;good++;if(good>1)continue;}
 // New point's line cap is implied by the previous point on each occupied line.
 array<int,7> old=masks;for(int i=0;i<n;i++){masks[i]|=1<<roots[i];codes[i]+=bit(roots[i]);}masks[n]=m;codes[n]=code;P.push_back(x);self(self,x+1);P.pop_back();for(int i=0;i<n;i++)codes[i]-=bit(roots[i]);masks=old;
 }
 };for(int t=0;t<18;t++){int b=t==17?1:17+t;P={0,b};masks={};codes={};masks[0]=masks[1]=1<<t;codes[0]=codes[1]=bit(t);dfs(dfs,1);}
 cerr<<"id "<<id<<" K "<<K<<" visits";for(int k=2;k<=7;k++)cerr<<" "<<visits[k];cerr<<" tests "<<tests<<" local "<<local<<" infpass "<<infpass<<" good "<<goodcases<<" unique "<<full.size()<<"\n";
 for(auto ar:full){cout<<id<<" "<<K;for(int x:ar)cout<<" "<<x;cout<<"\n";}
 }
}
