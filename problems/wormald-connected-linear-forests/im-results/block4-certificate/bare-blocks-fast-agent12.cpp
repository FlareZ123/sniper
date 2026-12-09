// Exact closure for rooted bare block trees with long-fragment ports.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using V=array<int,3>;
const V Z={0,0,0},W={1,0,0},VV={2,1,1};
const V Q[6]={{},{},{-1,-1,-1},{-2,-1,-1},{-3,-1,-2},{-4,-2,-2}};
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
V neg(V a){for(int&i:a)i=-i;return a;} V sg(int c,V a){return c?neg(a):a;}
V scale(int n,V a){for(int&i:a)i*=n;return a;}
int R=2,M=3,S,NP,NT,CB=1,MAXN=5;
struct P{int p;V z;}; struct T{int c,f,l;V d;};
int pid(int p,V z){if(p<1||p>4)return -1;for(int x:z)if(abs(x)>R)return -1;int s=2*R+1;return ((p-1)*s+z[0]+R)*s*s+(z[1]+R)*s+z[2]+R;}
P pdec(int i){int s=2*R+1;V z;for(int j=2;j>=0;j--){z[j]=i%s-R;i/=s;}return {i+1,z};}
int tid(int c,int f,int l,V d){if(f<0||f>4||l<0||l>4)return -1;for(int x:d)if(abs(x)>M)return -1;return ((c*5+f)*5+l)*S*S*S+(d[0]+M)*S*S+(d[1]+M)*S+d[2]+M;}
T tdec(int i){V d;for(int j=2;j>=0;j--){d[j]=i%S-M;i/=S;}int l=i%5;i/=5;int f=i%5;return {i/5,f,l,d};}
V H(int p){return p?Q[p+1]:Z;}
struct Bits{vector<U>b;Bits(int n=0):b((n+63)/64){};void set(int i){if(i>=0)b[i/64]|=U(1)<<(i%64);}bool has(int i)const{return (b[i/64]>>(i%64))&1;}bool subset(const Bits&z)const{for(size_t i=0;i<b.size();i++)if(b[i]&~z.b[i])return false;return true;}int size()const{int n=0;for(auto x:b)n+=__builtin_popcountll(x);return n;}template<class Fn>void each(Fn fn)const{for(size_t j=0;j<b.size();j++){U x=b[j];while(x){int i=64*j+__builtin_ctzll(x);x&=x-1;fn(i);}}}void merge(const Bits&z){for(size_t i=0;i<b.size();i++)b[i]|=z.b[i];}};
vector<Bits> ju,jb; Bits leaf,virt; vector<array<int,3>> tr; vector<vector<int>> cl;vector<bool> targets;
void init(){S=2*M+1;NP=4*pow(2*R+1,3);NT=50*S*S*S;leaf=Bits(NP);ju.assign(NP,Bits(NP));jb.assign(NP*NP,Bits(NP));cl.resize(NT);targets.resize(NP);tr.assign(NT*NP,{-1,-1,-1});
 auto join=[&](int i,int j,Bits&out){int k=(i>=0)+(j>=0),s=2-k;P p=i>=0?pdec(i):P{0,Z},q=j>=0?pdec(j):P{0,Z};for(int c=0;c<(i>=0?2:1);c++)for(int d=0;d<(j>=0?2:1);d++)for(int r=0;r<=s;r++){
 int deg[2]={1+r,s-r},w[2]={1+2*r,1+2*(s-r)};V e=scale(2*r-s,VV);
 if(i>=0){deg[c]++;w[c]+=p.p;e=add(e,sg(c,add(p.z,neg(Q[p.p+1]))));}
 if(j>=0){deg[d]++;w[d]+=q.p;e=add(e,sg(d,add(q.z,neg(Q[q.p+1]))));}
 if(deg[0]<1||deg[0]>2||deg[1]<1||deg[1]>2||w[0]>4||w[1]<2||w[1]>5)continue;
 out.set(pid(w[0],add(add(e,neg(Q[w[1]])),Q[w[0]+1])));}};
 join(-1,-1,leaf);for(int i=0;i<NP;i++){join(i,-1,ju[i]);for(int j=0;j<NP;j++)join(i,j,jb[i*NP+j]);P p=pdec(i);if(p.p<=3){V d=add(add(add(p.z,neg(Q[p.p+1])),VV),Q[p.p+2]);targets[i]=all_of(d.begin(),d.end(),[](int x){return abs(x)<=CB;});}}
 for(int i=0;i<NT;i++){auto[c,f,l,d]=tdec(i);if((!f&&c)||(!l&&f))continue;V raw=add(add(d,neg(H(f))),neg(sg(c,H(l))));for(int j=0;j<NP;j++){auto[p,z]=pdec(j);auto &t=tr[i*NP+j];if(l<4)t[0]=tid(c,f,l+1,add(add(raw,sg(1-c,z)),add(H(f),sg(c,H(l+1)))));for(int s=0;s<2;s++){int a=l+1+(s==c?p:0),u=1+(s!=c?p:0);if(u>4||a>5||(!f&&a>4))continue;V x=add(raw,sg(s,add(z,neg(Q[p+1]))));int ff=f?f:a;if(f)x=add(x,sg(c,Q[a]));x=add(x,add(H(ff),sg(1-c,H(u))));t[1+s]=tid(1-c,ff,u,x);}}
 if(!f)continue;auto out=[&](int p,int b,V e){if(p<1||p>4||b<2||b>5)return;int k=pid(p,add(add(e,neg(Q[b])),Q[p+1]));if(k>=0)cl[i].push_back(k);};if(c==0)out(1,f+l+1,neg(raw));else{out(f+1,l+1,raw);out(l+1,f+1,neg(raw));}}
 virt=Bits(NP);virt.set(pid(2,Z)); cerr<<"INIT NP "<<NP<<" NT "<<NT<<endl;
}
Bits unary(const Bits&a){Bits o(NP);a.each([&](int i){o.merge(ju[i]);});return o;}
Bits binary(const Bits&a,const Bits&b){Bits o(NP);a.each([&](int i){b.each([&](int j){o.merge(jb[i*NP+j]);});});return o;}
Bits step(const Bits&a,const Bits&b){Bits o(NT);vector<int> ps;b.each([&](int j){ps.push_back(j);});a.each([&](int i){for(int j:ps)for(int k:tr[i*NP+j])o.set(k);});return o;}
Bits close(const Bits&a){Bits o(NP);a.each([&](int i){for(int k:cl[i])o.set(k);});return o;}
bool valid(const Bits&a){bool yes=false;a.each([&](int i){if(targets[i])yes=true;});return yes;}
struct DSU{vector<int> p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int get(int x){return x==p[x]?x:p[x]=get(p[x]);}bool merge(int x,int y){x=get(x);y=get(y);if(x==y)return false;p[x]=y;return true;}};
struct Term{int signmask,open;V offset; bool operator<(const Term&b)const{return tie(signmask,open,offset)<tie(b.signmask,b.open,b.offset);}};
struct Block{int n,k,code;vector<pair<int,int>>edges;vector<int>ports;vector<vector<Term>>trans;};vector<Block>blocks;
void prepare(Block&b){int n=b.n,k=b.k,m=b.edges.size();int pow4=1<<(2*k);b.trans.resize(pow4);vector<set<Term>>tmp(pow4);
 for(int em=0;em<(1<<m);em++){
  vector<int> rd(n);DSU ds[2]={DSU(n),DSU(n)};bool ok=true;
  for(int j=0;j<m;j++){auto[u,v]=b.edges[j];int c=(em>>j)&1;rd[u]+=!c;rd[v]+=!c;if(!ds[c].merge(u,v)){ok=false;break;}}
  if(!ok)continue;
  for(int pm=0;pm<(1<<k);pm++){
   auto dr=rd;dr[0]++;for(int j=0;j<k;j++)dr[b.ports[j]]+=!((pm>>j)&1);
   if(any_of(dr.begin(),dr.end(),[](int x){return x<1||x>2;}))continue;
   array<vector<int>,2> sz={vector<int>(n),vector<int>(n)};for(int c=0;c<2;c++)for(int i=0;i<n;i++)sz[c][ds[c].get(i)]++;
   for(int pw=0;pw<pow4;pw++){
    auto wt=sz;V e=Z;for(int j=0;j<k;j++){int p=1+((pw>>(2*j))&3),c=(pm>>j)&1;wt[c][ds[c].get(b.ports[j])]+=p;e=add(e,neg(sg(c,Q[p+1])));}
    int root=ds[0].get(0),p=wt[0][root];if(p>4)continue;ok=true;
    for(int c=0;c<2;c++)for(int i=0;i<n;i++)if(wt[c][i]&&!(c==0&&i==root)){int w=wt[c][i];if(w<2||w>5){ok=false;break;}e=add(e,sg(c,Q[w]));}
    if(ok)tmp[pw].insert({pm,p,add(e,Q[p+1])});
   }
  }
 }
 for(int i=0;i<pow4;i++)b.trans[i].assign(tmp[i].begin(),tmp[i].end());
}
// All labelled edge sets, with root fixed at 0. Canonicalization under permutations fixing root.
void make_blocks(){for(int n=4;n<=MAXN;n++){vector<pair<int,int>> es;int id[8][8];for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=es.size();es.push_back({i,j});}int M=es.size();unordered_set<int>seen;
 for(int m=0;m<(1<<M);m++){int ne=__builtin_popcount((unsigned)m);if(ne<=n||2*ne>=3*n)continue;vector<int>d(n);vector<pair<int,int>>E;bool ok=true;for(int j=0;j<M;j++)if((m>>j)&1){auto[u,v]=es[j];if(++d[u]>3||++d[v]>3){ok=false;break;}E.push_back({u,v});}if(!ok||d[0]!=2||*min_element(d.begin(),d.end())<2)continue;
 // Check connectivity after each single-edge deletion (also implies connectedness).
 for(int j=0;j<ne;j++){DSU ds(n);for(int l=0;l<ne;l++)if(l!=j)ds.merge(E[l].first,E[l].second);int a=ds.get(0);for(int i=1;i<n;i++)if(ds.get(i)!=a){ok=false;break;}if(!ok)break;}if(!ok)continue;
 if(seen.count(m))continue;vector<int> p(n);iota(p.begin(),p.end(),0);do{int mm=0;for(auto[u,v]:E)mm|=1<<id[p[u]][p[v]];seen.insert(mm);}while(next_permutation(p.begin()+1,p.end()));
 Block b;b.n=n;b.code=m;b.edges=E;for(int i=1;i<n;i++)if(d[i]==2)b.ports.push_back(i);b.k=b.ports.size();prepare(b);blocks.push_back(move(b));
 }
 }map<int,int>cnt;for(auto&b:blocks)cnt[b.k]++;cerr<<"BLOCKS "<<blocks.size();for(auto[k,c]:cnt)cerr<<" arity"<<k<<":"<<c;cerr<<endl;}
// Stop as soon as the output contains a known representative. Otherwise exhaust all tuples.
Bits blockjoin(const Block&b,const vector<const Bits*>&children,const function<bool(const Bits&)>&done){
 Bits out(NP);vector<vector<int>>xs;for(auto u:children){vector<int>v;u->each([&](int j){v.push_back(j);});sort(v.begin(),v.end(),[](int i,int j){P a=pdec(i),b=pdec(j);auto f=[](P a){return abs(a.z[0])+abs(a.z[1])+abs(a.z[2]);};return tuple<int,int,int>(f(a),abs(a.p-2),i)<tuple<int,int,int>(f(b),abs(b.p-2),j);});if(v.empty())return out;xs.push_back(move(v));}
 vector<P> pp;bool stop=false;int inserted=0;
 function<void(int,int)> rec=[&](int i,int pw){if(stop)return;if(i==b.k){for(auto t:b.trans[pw]){V e=t.offset;for(int j=0;j<b.k;j++)e=add(e,sg((t.signmask>>j)&1,pp[j].z));int id=pid(t.open,e);if(id>=0&&!out.has(id)){out.set(id);inserted++;if((inserted%4==0)&&done(out)){stop=true;return;}}}return;}for(int x:xs[i]){auto p=pdec(x);pp.push_back(p);rec(i+1,pw|((p.p-1)<<(2*i)));pp.pop_back();if(stop)return;}};rec(0,0);return out;
}
struct Node{Bits b;int key,n;bool alive=true;string witness;};vector<Node> pn,tn;vector<int> pa,ta[3];vector<pair<bool,int>>todo;
string cat(string a,string b){if(a.size()+b.size()>1000)return a.substr(0,200)+"..."+b.substr(0,200);return a+b;}
bool insert(bool isP,int key,Bits b,string w){auto&ns=isP?pn:tn;auto&A=isP?pa:ta[key];if(isP&&!valid(b)){cerr<<"FAIL P size "<<b.size()<<" witness "<<w<<endl; b.each([&](int i){auto[p,z]=pdec(i);cerr<<p<<":"<<z[0]<<","<<z[1]<<","<<z[2]<<";";});cerr<<endl;exit(1);}int n=b.size();for(int i:A)if(ns[i].n<=n&&ns[i].b.subset(b))return false;size_t j=0;for(int i:A){if(n<=ns[i].n&&b.subset(ns[i].b))ns[i].alive=false;else A[j++]=i;}A.resize(j);A.push_back(ns.size());todo.emplace_back(isP,ns.size());ns.push_back({move(b),key,n,true,move(w)});return true;}
vector<int> liveT(){vector<int>a;for(auto&v:ta)a.insert(a.end(),v.begin(),v.end());return a;}
int nextkey(int k){return min(2,k+1);}
// A disjoint binary partition of the input palette; each node stores its intersection.
struct Group{Bits common;int size,leaf=-2,l=-1,r=-1;};vector<Group>groups;
const Bits& pbits(int i){return i<0?virt:pn[i].b;}
int group(vector<int> a){assert(!a.empty());Bits c=pbits(a[0]);for(size_t i=1;i<a.size();i++)for(size_t j=0;j<c.b.size();j++)c.b[j]&=pbits(a[i]).b[j];int id=groups.size();groups.push_back({c,(int)a.size()});if(a.size()==1){groups[id].leaf=a[0];return id;}
 vector<int>freq(NP);for(int i:a)pbits(i).each([&](int j){freq[j]++;});int k=-1,score=-1;for(int j=0;j<NP;j++)if(freq[j]>0&&freq[j]<(int)a.size()){int f=min(freq[j],(int)a.size()-freq[j]);if(f>score){score=f;k=j;}}vector<int>x,y;if(k>=0){for(int i:a)(pbits(i).has(k)?x:y).push_back(i);}else{ // duplicate sets (virtual may equal a representative)
 x.assign(a.begin(),a.begin()+a.size()/2);y.assign(a.begin()+a.size()/2,a.end());}
 int l=group(x),r=group(y);groups[id].l=l;groups[id].r=r;return id;}
void block_ops(bool final,size_t&checks,unsigned long long &covered){vector<int>alph=pa;alph.push_back(-1);groups.clear();int rt=group(alph);for(auto&b:blocks){vector<int>g(b.k,rt);function<void()>rec=[&](){vector<const Bits*> cs;for(int j:g)cs.push_back(&groups[j].common);auto done=[&](const Bits&v){for(int j:pa)if(pn[j].b.subset(v))return true;return false;};Bits v=blockjoin(b,cs,done);checks++;bool ok=done(v);if(ok){unsigned long long z=1;for(int j:g)z*=groups[j].size;covered+=z;return;}int k=-1;for(int i=0;i<b.k;i++)if(groups[g[i]].l>=0&&(k<0||groups[g[i]].size>groups[g[k]].size))k=i;if(k<0){if(final){cerr<<"FINAL uncovered block "<<b.n<<" "<<b.code<<endl;abort();}string w="B"+to_string(b.n)+"/"+to_string(b.code)+"(";for(int j:g){int x=groups[j].leaf;w=cat(w,x<0?"E,":pn[x].witness+",");}insert(true,0,move(v),w+")");covered++;return;}int old=g[k];g[k]=groups[old].l;rec();g[k]=groups[old].r;rec();g[k]=old;};rec();cerr<<"block "<<b.n<<"/"<<b.code<<" arity "<<b.k<<" checks "<<checks<<" represented "<<covered<<" P "<<pa.size()<<endl;}}
int main(int argc,char**argv){if(argc>1)MAXN=stoi(argv[1]);if(argc>2)R=stoi(argv[2]);if(argc>3)M=stoi(argv[3]);if(argc>4)CB=stoi(argv[4]);assert(MAXN<=7&&R>=1&&M>=1);init();make_blocks();Bits seed(NT);seed.set(tid(0,0,0,Z));insert(true,0,leaf,"v");insert(false,0,seed,"C(");size_t dummy=0;unsigned long long represented=0;size_t processed=0;size_t i=0;while(true){for(;i<todo.size();i++){auto[isp,idx]=todo[i];if(isp){if(!pn[idx].alive)continue;auto n=pn[idx];insert(true,0,unary(n.b),"J("+n.witness+")");auto p=pa;for(int j:p){auto x=pn[j];insert(true,0,binary(n.b,x.b),cat("J("+n.witness+",",x.witness+")"));}for(int j:liveT()){auto x=tn[j];insert(false,nextkey(x.key),step(x.b,n.b),cat(x.witness,n.witness+","));}}
 else{if(!tn[idx].alive)continue;auto n=tn[idx];if(n.key>=2)insert(true,0,close(n.b),n.witness+")");insert(false,nextkey(n.key),step(n.b,virt),n.witness+"E,");auto p=pa;for(int j:p){auto x=pn[j];insert(false,nextkey(n.key),step(n.b,x.b),cat(n.witness,x.witness+","));}}processed++;if(processed%100==0){cerr<<"step "<<processed<<" queue "<<i<<"/"<<todo.size()<<" P "<<pa.size()<<" T ";for(auto&a:ta)cerr<<a.size()<<",";cerr<<" blockchecks "<<dummy<<endl;}}
 size_t before=todo.size();block_ops(false,dummy,represented);cerr<<"BLOCK PHASE "<<dummy<<" represented "<<represented<<" new "<<todo.size()-before<<" P "<<pa.size()<<endl;if(todo.size()==before)break;}
 cerr<<"SATURATED P "<<pa.size()<<" T ";for(auto&a:ta)cerr<<a.size()<<",";cerr<<endl;
 auto contains=[&](bool isP,int key,const Bits&b){auto&ns=isP?pn:tn;auto&A=isP?pa:ta[key];int n=b.size();for(int i:A)if(ns[i].n<=n&&ns[i].b.subset(b))return true;return false;};assert(contains(true,0,leaf)&&contains(false,0,seed));size_t checks=0;
 for(int i:pa){auto&a=pn[i];assert(valid(a.b));assert(contains(true,0,unary(a.b)));checks++;for(int j:pa){auto&b=pn[j];assert(contains(true,0,binary(a.b,b.b)));checks++;}}
 for(int i:liveT()){auto&a=tn[i];if(a.key>=2){assert(contains(true,0,close(a.b)));checks++;}assert(contains(false,nextkey(a.key),step(a.b,virt)));checks++;for(int j:pa){auto&b=pn[j];assert(contains(false,nextkey(a.key),step(a.b,b.b)));checks++;}}
 unsigned long long total=0;size_t bc=0;block_ops(true,bc,total);cerr<<"CLOSED checks "<<checks<<" blockrect "<<bc<<" represented "<<total<<endl;
}
