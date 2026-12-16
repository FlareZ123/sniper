// Exact finite-state proof for unicyclic bare components with cycle length >=5.
// Usage: ./check core | python3 tree-seeds.py | ./check ancestry
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using V=array<int,3>;
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}V neg(V a){for(auto&x:a)x=-x;return a;}V sg(int c,V a){return c?neg(a):a;}V Z={0,0,0};V Q[6]={{},{},{-1,-1,-1},{-2,-1,-1},{-3,-1,-2},{-4,-2,-2}};V H(int p){return p?Q[p+1]:Z;}
struct P{int p;V z;};
vector<vector<P>> F={
 {{2,{0,0,0}}},
 {{1,{0,-1,0}},{3,{0,0,0}},{3,{0,1,0}}},
 {{1,{0,-1,-1}},{1,{0,0,-1}},{2,{0,0,0}},{3,{0,0,-1}},{3,{0,1,-1}}},
 {{1,{0,-1,-1}},{1,{0,0,-1}},{2,{0,-1,1}},{2,{0,0,0}},{2,{0,0,1}},{4,{0,-1,1}},{4,{0,0,0}},{4,{0,0,1}},{4,{0,1,1}}},
 {{1,{-1,-1,-1}},{3,{-1,0,-1}}},
 {{1,{1,0,0}},{2,{-1,-1,0}},{2,{-1,0,0}},{4,{-1,-1,0}},{4,{-1,0,0}}},
 {{1,{-1,-1,-1}},{1,{1,-1,0}},{1,{1,0,0}},{2,{-1,-1,-1}},{2,{-1,0,-1}},{2,{1,0,1}},{2,{1,1,1}},{3,{-1,-1,0}},{3,{-1,0,0}},{3,{-1,1,0}},{4,{-1,-1,-1}},{4,{-1,0,-1}}}
};
struct S{int c,f,l;V d;};int M=3,R=2,side,N,NP,WP,W;
int encode(int c,int f,int l,V d){for(int x:d)if(abs(x)>M)return -1;return (((c*5+f)*5+l)*side+d[0]+M)*side*side+(d[1]+M)*side+d[2]+M;}
S decode(int i){V d;for(int j=2;j>=0;j--){d[j]=i%side-M;i/=side;}int l=i%5;i/=5;int f=i%5;return {i/5,f,l,d};}
int pid(int p,V z){int t=2*R+1;for(int x:z)if(abs(x)>R)return -1;return (((p-1)*t+z[0]+R)*t+z[1]+R)*t+z[2]+R;}
P pdecode(int i){V z;int t=2*R+1;for(int j=2;j>=0;j--){z[j]=i%t-R;i/=t;}return {i+1,z};}
struct Bits{vector<U>b;Bits(int n=0):b((n+63)/64){};void set(int i){if(i>=0)b[i/64]|=U(1)<<(i%64);}bool has(int i)const{return (b[i/64]>>(i%64))&1;}bool empty()const{for(auto x:b)if(x)return false;return true;}bool subset(const Bits&z)const{for(size_t i=0;i<b.size();i++)if(b[i]&~z.b[i])return false;return true;}int size()const{int n=0;for(auto x:b)n+=__builtin_popcountll(x);return n;}void intersect(const Bits&z){for(size_t i=0;i<b.size();i++)b[i]&=z.b[i];}template<class Fn>void each(Fn fn)const{for(size_t j=0;j<b.size();j++){U x=b[j];while(x){int i=64*j+__builtin_ctzll(x);x&=x-1;fn(i);}}}bool operator==(const Bits&z)const{return b==z.b;}};
vector<array<vector<int>,7>> trans;vector<vector<int>> cls;
void init(){side=2*M+1;N=2*5*5*side*side*side;NP=4*(2*R+1)*(2*R+1)*(2*R+1);W=(N+63)/64;WP=(NP+63)/64;trans.resize(N);cls.resize(N);for(int i=0;i<N;i++){auto [c,f,l,d]=decode(i);if((!f&&c)||(!l&&f))continue;V raw=add(add(d,neg(H(f))),neg(sg(c,H(l))));for(int j=0;j<7;j++){auto&t=trans[i][j];for(auto[p,z]:F[j]){auto e=add(z,neg(Q[p+1]));if(l<4){auto x=add(add(raw,sg(1-c,z)),add(H(f),sg(c,H(l+1))));int k=encode(c,f,l+1,x);if(k>=0)t.push_back(k);}for(int s=0;s<2;s++){int a=l+1+(s==c?p:0),u=1+(s!=c?p:0);if(u>4||a>5||(!f&&a>4))continue;auto x=add(raw,sg(s,e));int ff=f?f:a;if(f)x=add(x,sg(c,Q[a]));x=add(x,add(H(ff),sg(1-c,H(u))));int k=encode(1-c,ff,u,x);if(k>=0)t.push_back(k);}}sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());}
if(!f)continue;auto out=[&](int p,int b,V d){if(p+1>5||p<1||b<2||b>5)return;int k=pid(p,add(add(d,neg(Q[b])),Q[p+1]));if(k>=0)cls[i].push_back(k);};if(c==0)out(1,f+l+1,neg(raw));else{out(f+1,l+1,raw);out(l+1,f+1,neg(raw));}}
}
Bits step(const Bits&b,int j){Bits r(N);b.each([&](int i){for(int k:trans[i][j])r.set(k);});return r;}Bits close(const Bits&b){Bits r(NP);b.each([&](int i){for(int k:cls[i])r.set(k);});return r;}
void print(const Bits&b){b.each([&](int i){auto[p,z]=pdecode(i);cout<<" "<<p<<","<<z[0]<<","<<z[1]<<","<<z[2];});cout<<"\n";}

namespace Core {
struct Node{Bits b;int key,n;string word;bool alive=true;};vector<Node> nodes;vector<int> anti[20];
int key(int l,int p,bool h){return (l*2+p)*2+h;}
void insert(Bits b,int k,string w){int n=b.size();auto&A=anti[k];for(int i:A)if(nodes[i].n<=n&&nodes[i].b.subset(b))return;size_t m=0;for(int i:A){if(n<=nodes[i].n&&b.subset(nodes[i].b))nodes[i].alive=false;else A[m++]=i;}A.resize(m);A.push_back(nodes.size());nodes.push_back({move(b),k,n,move(w),true});}
V Vv={2,1,1};bool target(const Bits&b,int p,bool special){int mask=0;b.each([&](int i){auto[w,z]=pdecode(i);if(w>3)return;auto d=add(add(add(z,neg(Q[w+1])),Vv),Q[w+2]);if(d==Z)mask|=1;if(d==(special?V{1,0,1}:V{1,0,0}))mask|=2;if(d==(special?V{-1,0,-1}:V{-1,0,0}))mask|=4;});return p?(mask&6)==6:mask&1;}
void run(bool special){nodes.clear();for(auto&a:anti)a.clear();cerr<<"N "<<N<<" NP "<<NP<<endl;Bits root(N);root.set(encode(0,0,0,Z));insert(root,key(0,1,false),"");int done=0;for(size_t i=0;i<nodes.size();i++){if(!nodes[i].alive)continue;auto n=nodes[i];int l=n.key/4,p=(n.key/2)%2,h=n.key%2;if(l==4&&h&&(!special||p)&&!target(close(n.b),p,special)){cerr<<"FAIL target "<<n.word<<" p "<<p<<" states "<<n.n<<endl;exit(1);}for(int j=0;j<(special?2-h:7);j++)insert(step(n.b,j),key(min(4,l+1),p^(j<=3),h||j!=0),n.word+char('0'+j));if(++done%500==0){int count=0;for(auto&a:anti)count+=a.size();cerr<<"done "<<done<<" nodes "<<nodes.size()<<" anti "<<count<<endl;}}
int count=0;for(auto&a:anti)count+=a.size();cerr<<(special?"SPECIAL CLOSED ":"CORE CLOSED ")<<done<<" nodes "<<nodes.size()<<" anti "<<count<<endl;
for(int k=16;k<20;k++){vector<Bits>A;for(int i:anti[k]){auto b=close(nodes[i].b);bool have=false;for(auto&a:A)if(a.subset(b)){have=true;break;}if(have)continue;A.erase(remove_if(A.begin(),A.end(),[&](auto&a){return b.subset(a);}),A.end());A.push_back(b);}cerr<<"key "<<k<<" n "<<anti[k].size()<<" profile anti "<<A.size()<<endl;if(!special)for(auto&a:A){cout<<k;print(a);}}
for(int k=0;k<20;k++)for(int i:anti[k]){auto&n=nodes[i];int l=k/4,p=k/2%2,h=k%2;assert(l!=4||!h||(special&&!p)||target(close(n.b),p,special));for(int j=0;j<(special?2-h:7);j++){auto b=step(n.b,j);bool ok=false;for(int a:anti[key(min(4,l+1),p^(j<=3),h||j!=0)])if(nodes[a].b.subset(b)){ok=true;break;}assert(ok);}}assert(any_of(anti[key(0,1,false)].begin(),anti[key(0,1,false)].end(),[&](int i){return nodes[i].b.subset(root);}));cerr<<"final closure verified"<<endl;
}
}
namespace Ancestry {
V Vv={2,1,1};V scale(int n,V a){for(auto&x:a)x*=n;return a;}
vector<array<vector<int>,7>> jt;
void jointrans(){jt.resize(NP);for(int i=0;i<NP;i++){auto p=pdecode(i);for(int j=0;j<7;j++){auto &out=jt[i][j];vector<P> other=j?F[j]:vector<P>{{0,Z}};int k=j?2:1,s=2-k;for(auto q:other)for(int c=0;c<2;c++)for(int d=0;d<(j?2:1);d++)for(int r=0;r<=s;r++){
int deg[2]={1,0},w[2]={1,1};V e=Z;deg[c]++;w[c]+=p.p;e=add(e,sg(c,add(p.z,neg(Q[p.p+1]))));if(j){deg[d]++;w[d]+=q.p;e=add(e,sg(d,add(q.z,neg(Q[q.p+1]))));}deg[0]+=r;deg[1]+=s-r;w[0]+=2*r;w[1]+=2*(s-r);if(deg[0]<1||deg[0]>2||deg[1]<1||deg[1]>2||w[0]>4||w[1]<2||w[1]>5)continue;e=add(add(add(e,scale(2*r-s,Vv)),neg(Q[w[1]])),Q[w[0]+1]);int a=pid(w[0],e);if(a>=0)out.push_back(a);
}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());}}}
Bits join(const Bits&b,int j){Bits r(NP);b.each([&](int i){for(int k:jt[i][j])r.set(k);});return r;}
int target(const Bits&b){int mask=0;b.each([&](int i){auto[w,z]=pdecode(i);if(w>3)return;auto d=add(add(add(z,neg(Q[w+1])),Vv),Q[w+2]);if(d==Z)mask|=1;if(d==V{1,0,0})mask|=2;if(d==V{-1,0,0})mask|=4;if(d==V{-1,0,-1})mask|=8;if(d==V{1,0,1})mask|=16;if(d==V{-1,-1,0})mask|=32;if(d==V{1,1,0})mask|=64;});return mask;}
int want(int p){return p?6:1;}
struct Node{Bits b;int p,n;string src;bool alive=true;};vector<Node>nodes;vector<int>anti[2];
void insert(Bits b,int p,string src){int t=target(b);if((t&want(p))!=want(p)){cerr<<"FAIL "<<src<<" parity "<<p<<" mask "<<t<<" n "<<b.size()<<endl;exit(1);}int n=b.size();auto&A=anti[p];for(int i:A)if(nodes[i].n<=n&&nodes[i].b.subset(b))return;size_t m=0;for(int i:A){if(n<=nodes[i].n&&b.subset(nodes[i].b))nodes[i].alive=false;else A[m++]=i;}A.resize(m);A.push_back(nodes.size());nodes.push_back({move(b),p,n,move(src),true});}
void run(){NP=4*(2*R+1)*(2*R+1)*(2*R+1);jointrans();string line;int id=0;vector<pair<int,Bits>> initial;while(getline(cin,line)){stringstream ss(line);int key;ss>>key;id++;if(!(key%2))continue;Bits b(NP);string x;while(ss>>x){replace(x.begin(),x.end(),',',' ');stringstream u(x);int p;V z;u>>p>>z[0]>>z[1]>>z[2];b.set(pid(p,z));}int p=key/2%2;initial.push_back({p,b});insert(b,p,to_string(id));}cerr<<"initial "<<nodes.size()<<" anti "<<anti[0].size()<<" "<<anti[1].size()<<endl;int done=0;for(size_t i=0;i<nodes.size();i++){if(!nodes[i].alive)continue;auto n=nodes[i];for(int j=0;j<7;j++)insert(join(n.b,j),n.p^(j<=3),n.src+"/"+to_string(j));if(++done%500==0)cerr<<"done "<<done<<" nodes "<<nodes.size()<<" anti "<<anti[0].size()<<" "<<anti[1].size()<<endl;}
for(auto&[p,b]:initial){bool ok=false;for(int i:anti[p])if(nodes[i].b.subset(b)){ok=true;break;}assert(ok);}int checks=0;for(int p=0;p<2;p++)for(int i:anti[p]){auto&n=nodes[i];assert((target(n.b)&want(p))==want(p));for(int j=0;j<7;j++){auto b=join(n.b,j);bool ok=false;for(int a:anti[p^(j<=3)])if(nodes[a].b.subset(b)){ok=true;break;}assert(ok);checks++;}}cerr<<"CLOSED done "<<done<<" nodes "<<nodes.size()<<" anti "<<anti[0].size()<<" "<<anti[1].size()<<" checks "<<checks<<endl;}
}
int main(int argc,char**argv){assert(argc==2);string mode=argv[1];if(mode=="core"){init();Core::run(false);Core::run(true);}else if(mode=="ancestry")Ancestry::run();else return 2;}
