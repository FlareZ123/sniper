/* Exact positive-certificate search among genus2_next candidates.
   g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=7 genus2_specialize.cpp -o genus2_specialize
   ./genus2_specialize candidates.txt count seed [fixed points=64]
   Search is sampled, not an exhaustive nonexistence test. */
#define main genus2_full_unused_main
#include "genus2_full.cpp"
#undef main
struct Field{W f;static constexpr W mask=(1ull<<44)-1;W mx(W a)const{return sub((a<<4)&mask,sc(f,at(a,10)));}W mm(W a,W b)const{W z=0;for(int i=10;i>=0;i--)z=add(mx(z),sc(a,at(b,i)));return z;}W pow(W a,U n)const{W z=1;while(n){if(n&1)z=mm(z,a);a=mm(a,a);n>>=1;}return z;}W reduce(W a)const{return remp(a,mon(11)|f);}bool irr()const{W g=mon(11)|f;for(int a=0;a<Q;a++)if(!eval(g,a))return false;return pow(mon(1),qp(11))==mon(1);}W atpoint(P p,W y)const{return add(reduce(p.a),mm(reduce(p.b),y));}};
struct Candidate{W h;array<Pair,4> p;vector<W> K;array<int,4> idx;};
vector<Candidate> load(string path){ifstream in(path);assert(in);vector<Candidate> out;string s;while(getline(in,s)){size_t h=s.find("h="),pp=s.find("p="),k=s.find("K=");assert(h!=string::npos&&pp!=string::npos&&k!=string::npos);Candidate c;c.h=pack(stoull(s.substr(h+2)));string z=s.substr(pp+2,k-pp-2);replace(z.begin(),z.end(),',',' ');istringstream a(z);for(auto&p:c.p)for(auto&u:p){U x,y;assert(a>>x>>y);u={pack(x),pack(y)};}z=s.substr(k+2);replace(z.begin(),z.end(),',',' ');istringstream b(z);U x;while(b>>x)c.K.push_back(pack(x));assert(c.K.size()==4);out.push_back(c);}return out;}
using Key=array<W,4>;Key key(const Pair&a){return {a[0].a,a[0].b,a[1].a,a[1].b};}
struct Point{Field F;W y;vector<Pair> A;};
struct HGroup{W h;vector<Candidate> C;vector<Pair> P;vector<Point> points;};
void points(HGroup&g,int n,U seed){mt19937_64 rng(seed);set<pair<W,W>> seen;while((int)g.points.size()<n){Field F{pack(rng()%qp(11))};if(!F.irr())continue;W h=F.reduce(g.h);if(!h)continue;W y=F.pow(h,(qp(11)+1)/4);if(F.mm(y,y)!=h)continue;for(int i=0;i<2;i++,y=sc(y,Q-1)){if(!seen.insert({F.f,y}).second)continue;Point pt{F,y,{}};for(auto p:g.P)pt.A.push_back({P{F.atpoint(p[0],y),0},P{F.atpoint(p[1],y),0}});g.points.push_back(move(pt));}}}
struct SmallMap{W p[11]={},lift[11]={};vector<W> ker;int rank=0;void insert(W v,W t){while(v){int k=deg(v),a=at(v,k);if(!p[k]){p[k]=sc(v,iv[a]);lift[k]=sc(t,iv[a]);rank++;return;}v=sub(v,sc(p[k],a));t=sub(t,sc(lift[k],a));}assert(t);ker.push_back(t);}};
struct TensorMap{W p[16]={};W reduce(W v)const{while(v){int k=deg(v);if(!p[k])break;v=sub(v,sc(p[k],at(v,k)));}return v;}void insert(W v){v=reduce(v);assert(v);int k=deg(v);p[k]=sc(v,iv[at(v,k)]);}};
int main(int argc,char**argv){setup();assert(argc>=4);auto C=load(argv[1]);U count=stoull(argv[2]),seed=stoull(argv[3]);int npts=argc>4?atoi(argv[4]):64;map<W,HGroup> group;for(auto c:C){auto &g=group[c.h];g.h=c.h;g.C.push_back(c);}vector<HGroup> G;for(auto&[h,g]:group){map<Key,int> ids;for(auto &c:g.C)for(int j=0;j<4;j++){Key k=key(c.p[j]);auto [it,newp]=ids.emplace(k,g.P.size());if(newp)g.P.push_back(c.p[j]);c.idx[j]=it->second;}points(g,npts,seed+code(h));cerr<<"POINTS h="<<code(h)<<" candidates="<<g.C.size()<<" distinctP="<<g.P.size()<<" points="<<g.points.size()<<"\n";G.push_back(move(g));}atomic<U> done(0),win(0),maxcheck(0),drops(0);double st=omp_get_wtime();
#pragma omp parallel
 {mt19937_64 rng(seed+31415927*omp_get_thread_num());
#pragma omp for schedule(static)
 for(U it=0;it<count;it++){auto&g=G[rng()%G.size()];auto&c=g.C[rng()%g.C.size()];auto&pt=g.points[rng()%g.points.size()];W a[4][2];bool ok=true;for(int j=0;j<4;j++){auto&p=pt.A[c.idx[j]];a[j][0]=p[0].a;a[j][1]=p[1].a;if(!a[j][0]||!a[j][1])ok=false;}if(!ok)continue;W A[4],B[4];for(int i=0;i<4;i++){A[i]=pt.F.mm(a[0][i&1],a[1][i>>1]);B[i]=pt.F.mm(a[2][i&1],a[3][i>>1]);}SmallMap M;for(int i=0;i<16;i++)M.insert(pt.F.mm(A[i&3],B[i>>2]),mon(i));if(M.rank!=11){drops++;continue;}TensorMap TM;for(W k:c.K)TM.insert(k);W extra=0;for(W k:M.ker)if((extra=TM.reduce(k)))break;assert(extra);auto K=span(c.K);U checks=0;for(W k:K){checks++;if(real(add(extra,k))){ok=false;break;}}U old=maxcheck.load();while(checks>old&&!maxcheck.compare_exchange_weak(old,checks)){}if(ok){win++;
#pragma omp critical
 {cout<<"WIN h="<<code(c.h)<<" f="<<code(pt.F.f)<<" y="<<code(pt.y)<<" p=";for(auto p:c.p)for(auto u:p)cout<<code(u.a)<<","<<code(u.b)<<",";cout<<" values=";for(auto &x:a)cout<<code(x[0])<<","<<code(x[1])<<",";cout<<" K=";for(W z:M.ker)cout<<code(z)<<",";cout<<endl;}}U d=++done;if(d%1000000==0){
#pragma omp critical
 {cerr<<"PROGRESS "<<d<<" win="<<win<<" maxchecks="<<maxcheck<<" drops="<<drops<<" seconds="<<omp_get_wtime()-st<<"\n";}}}}
 cerr<<"DONE trial="<<done<<" wins="<<win<<" maxchecks="<<maxcheck<<" drops="<<drops<<" seconds="<<omp_get_wtime()-st<<"\n";}
