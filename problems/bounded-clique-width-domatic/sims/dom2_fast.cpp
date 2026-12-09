#define main coloronly_main
#include "dom2.cpp"
#undef main
using N=array<int,3>; using U=uint64_t;
struct S {N n,d;int e,t; P p;};
int D,B;bool restricted,closed;string prefix;
int edgebit(int i,int j){if(i>j)swap(i,j);return i==0?1<<(j-1):4;}
int kind(const S&s,int i){return (s.n[i]>0)+2*((s.t>>i)&1);}
int sig(const S&s){return kind(s,0)+4*kind(s,1)+16*kind(s,2);}
int key(const S&s){int r=0;for(int x:s.n)r=r*B+x;for(int x:s.d)r=r*B+x;return (r*8+s.e)*8+s.t;}
S perm(const S&s,int k){if(!k)return s;S t;auto p=perms[k];t.e=t.t=0;for(int i=0;i<3;i++){t.n[p[i]]=s.n[i];t.d[p[i]]=s.d[i];if(s.t&(1<<i))t.t|=1<<p[i];}for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(s.e&edgebit(i,j))t.e|=edgebit(p[i],p[j]);t.p=permute(s.p,k);return t;}
bool equal(const S&a,const S&b){return a.n==b.n&&a.d==b.d&&a.e==b.e&&a.t==b.t&&a.p==b.p;}
S leafS(int k){if(k==3)return {{1,0,0},{0,D,D},0,1,{leaf(0,1,closed),leaf(0,2,closed)}};if(k==1)return {{1,0,0},{D,D,D},0,0,{0xccd,0xcce}};return {{0,0,0},{0,D,D},0,1,{0xcc0}};}
S joinS(S s,int i,int j){s.e|=edgebit(i,j);s.d[i]=min(D,s.d[i]+s.n[j]);s.d[j]=min(D,s.d[j]+s.n[i]);for(W& x:s.p){int y=get(x,i),z=get(x,j);x=setl(setl(x,i,y|((z&3)<<2)),j,z|((y&3)<<2));}return s;}
S relS(S s,int i,int j){s.n[j]=min(D,s.n[i]+s.n[j]);s.n[i]=0;s.d[j]=min(s.d[i],s.d[j]);s.d[i]=D;if(s.t&(1<<i))s.t|=1<<j;s.t&=~(1<<i);int k=3-i-j;s.e=(s.e&(edgebit(i,k)|edgebit(j,k)))?edgebit(j,k):0;for(W& x:s.p){int y=get(x,i),z=get(x,j);x=setl(setl(x,j,((y|z)&3)|((y&z)&12)),i,E);}return s;}
S unionS(const S&a,const S&b){S t;for(int i=0;i<3;i++){t.n[i]=min(D,a.n[i]+b.n[i]);t.d[i]=min(a.d[i],b.d[i]);}t.e=a.e|b.e;t.t=a.t|b.t;t.p.reserve(a.p.size()*b.p.size());for(W x:a.p)for(W y:b.p)t.p.push_back(((x|y)&0x333)|((x&y)&0xccc));return t;}
bool numdom(const S&a,const S&b){if(sig(a)!=sig(b)||(a.e&~b.e))return false;for(int i=0;i<3;i++)if(a.n[i]<b.n[i]||a.d[i]<b.d[i])return false;return true;}
bool pdom(const P&a,const P&b){for(W x:a){bool ok=false;for(W y:b)if((x&y)==x){ok=true;break;}if(!ok)return false;}return true;}
bool bad(const S&s){for(int i=0;i<3;i++)if(s.d[i]<D)return false;for(W x:s.p)if((x&0xccc)==0xccc)return false;return true;}
using Mask=array<U,64>;array<Mask,4096> down;
void init(){for(int w=0;w<4096;w++)for(int s=w;;s=(s-1)&w){down[w][s/64]|=1ull<<(s%64);if(!s)break;}}
struct Node{S s; bool live,done;int a,b,op,pi,pj,pk;vector<pair<int,S>> orbits;};
vector<Node> nodes;vector<int> front[64];vector<vector<pair<int,int>>> buckets;unordered_map<int,vector<int>> eligible;priority_queue<pair<int,int>> agenda;
U tries=0,comparisons=0;int alive=0;bool priority=true;
vector<int>& elig(const S& s){int k=key(s);auto it=eligible.find(k);if(it!=eligible.end())return it->second;vector<int> v;S a=s;for(int n0=s.n[0]?D:0;n0>=s.n[0];n0--)for(int n1=s.n[1]?D:0;n1>=s.n[1];n1--)for(int n2=s.n[2]?D:0;n2>=s.n[2];n2--)for(int d0=D;d0>=s.d[0];d0--)for(int d1=D;d1>=s.d[1];d1--)for(int d2=D;d2>=s.d[2];d2--){a.n={n0,n1,n2};a.d={d0,d1,d2};for(int e=0;e<8;e++)if(!(e&~s.e)){a.e=e;v.push_back(key(a));}}return eligible.emplace(k,move(v)).first->second;}
void printS(const S&s,ostream&f){for(int x:s.n)f<<x<<" ";for(int x:s.d)f<<x<<" ";f<<s.e<<" "<<s.t<<" "<<s.p.size();for(W x:s.p)f<<" "<<x;f<<"\n";}
void dump(int i,ostream&f,set<int>&seen){if(!seen.insert(i).second)return;const Node&n=nodes[i];if(n.a>=0)dump(n.a,f,seen);if(n.b>=0)dump(n.b,f,seen);f<<i<<" "<<n.op<<" "<<n.a<<" "<<n.b<<" "<<n.pi<<" "<<n.pj<<" "<<n.pk<<"\n";}
int add(S s,int a=-1,int b=-1,int op=0,int pi=0,int pj=0){tries++;if(bad(s)){s.p=prune(move(s.p));int id=nodes.size();nodes.push_back({move(s),true,false,a,b,op,pi,pj,0,{}});cerr<<"BAD D="<<D<<" restricted="<<restricted<<" id="<<id<<" tries="<<tries<<"\n";printS(nodes.back().s,cerr);ofstream f(prefix+".witness");f<<D<<" "<<closed<<" "<<id<<"\n";set<int> seen;dump(id,f,seen);f.close();exit(0);}Mask m{};bool built=false;for(int k:elig(s))for(auto [id,j]:buckets[k])if(nodes[id].live){const P& p=nodes[id].orbits[j].second.p;comparisons++;if(s.p.size()<24){if(pdom(p,s.p))return -1;}else{if(!built){for(W w:s.p)for(int l=0;l<64;l++)m[l]|=down[w][l];built=true;}bool ok=true;for(W w:p)if(!(m[w/64]&(1ull<<(w%64)))){ok=false;break;}if(ok)return -1;}}
s.p=prune(move(s.p));int o=sig(s);vector<pair<int,S>> orb;for(int k=0;k<6;k++){S t=perm(s,k);bool dup=false;for(auto& x:orb)if(equal(x.second,t)){dup=true;break;}if(!dup)orb.emplace_back(k,move(t));}for(auto& [j,t]:orb){auto &v=front[sig(t)];for(int id:v)if(nodes[id].live){auto &u=nodes[id].s;if(numdom(t,u)&&pdom(t.p,u.p)){nodes[id].live=false;alive--;}}}
int id=nodes.size();int score=0;for(int i=0;i<3;i++)score+=s.n[i]*2+s.d[i];score-=__builtin_popcount(s.e);score=priority?score*10000-int(s.p.size()):-id;nodes.push_back({move(s),true,false,a,b,op,pi,pj,0,move(orb)});alive++;front[o].push_back(id);for(int j=0;j<int(nodes[id].orbits.size());j++)buckets[key(nodes[id].orbits[j].second)].push_back({id,j});agenda.push({score,id});return id;}
int main(int argc,char**argv){D=atoi(argv[1]);closed=string(argv[2])=="closed";restricted=string(argv[3])=="restricted";prefix=argv[4];priority=argc<6||string(argv[5])!="fifo";B=D+1;int cap=64;for(int i=0;i<6;i++)cap*=B;buckets.resize(cap);init();if(restricted){add(leafS(1),-1,-1,0,1);add(leafS(2),-1,-1,0,2);}else add(leafS(3),-1,-1,0,3);vector<int> done;int it=0;while(!agenda.empty()){int id=agenda.top().second;agenda.pop();if(!nodes[id].live)continue;S a=nodes[id].s;done.push_back(id);nodes[id].done=true;for(int j=0;j<3;j++)if(kind(a,j))for(int k=0;k<3;k++)if(j!=k){if(kind(a,k)&&j<k&&!(a.e&edgebit(j,k))&&(!restricted||(a.n[j]&&(a.t&(1<<k)))||(a.n[k]&&(a.t&(1<<j)))))add(joinS(a,j,k),id,-1,1,j,k);add(relS(a,j,k),id,-1,2,j,k);}
for(int bid:done){if(!nodes[id].live)break;if(!nodes[bid].live)continue;auto orb=nodes[bid].orbits;for(auto&[p,b]:orb)add(unionS(a,b),id,bid,3,p,0);}if(++it%100==0)cerr<<it<<" done "<<nodes.size()<<" inserted "<<alive<<" live "<<agenda.size()<<" pending "<<tries<<" tries "<<comparisons<<" comparisons\n";}
cerr<<"CLOSED D="<<D<<" restricted="<<restricted<<" nodes="<<nodes.size()<<" alive="<<alive<<" tries="<<tries<<" comparisons="<<comparisons<<"\n";ofstream f(prefix+".cert");f<<D<<" "<<closed<<" "<<alive<<"\n";for(auto&n:nodes)if(n.live)printS(n.s,f);}
