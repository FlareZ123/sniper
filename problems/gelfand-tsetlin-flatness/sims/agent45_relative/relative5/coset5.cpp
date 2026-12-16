// Signed Young-coset module evaluation of relative JM operators over F5.
#define main oldmain
#include "rel5.cpp"
#undef main
#include <map>
#include <set>
#include <memory>
#include <unordered_map>
struct Module{
 int n,N,sgn;vector<int> sizes,first;vector<uint64_t> keys;unordered_map<uint64_t,int> ids;vector<vector<uint32_t>> left,right;
 int color(uint64_t x,int i){return (x>>(4*i))&15;}
 uint64_t swapc(uint64_t x,int a,int b){uint64_t t=color(x,a)^color(x,b);return x^(t<<(4*a))^(t<<(4*b));}
 bool odd(uint64_t x,int a,int b,int c){if(a>b)swap(a,b);int t=0;for(int z=a+1;z<b;z++)t^=color(x,z)==c;return t;}
 uint32_t entry(uint64_t x,int a,int b,bool rt){int ca=color(x,a),cb=color(x,b);int neg=0;if(ca==cb){assert(!rt);neg=(sgn>>ca)&1;}else{if(sgn>>ca&1)neg^=odd(x,a,b,ca);if(sgn>>cb&1)neg^=odd(x,a,b,cb);}return uint32_t(ids.at(swapc(x,a,b)))|(uint32_t(neg)<<31);}
 Module(vector<int> z,int s):sgn(s),sizes(z){n=accumulate(z.begin(),z.end(),0);assert(n<=13&&z.size()<=16&&z.back()==1&&z[z.size()-2]==1);vector<int>a;for(int i=0;i<(int)z.size();i++){first.push_back(a.size());for(int j=0;j<z[i];j++)a.push_back(i);if(z[i]==1)assert(!(sgn>>i&1));}do{uint64_t k=0;for(int j=0;j<n;j++)k|=uint64_t(a[j])<<(4*j);keys.push_back(k);}while(next_permutation(a.begin(),a.end()));N=keys.size();assert(N<0x80000000u);ids.reserve(N*2);for(int i=0;i<N;i++)ids.emplace(keys[i],i);left.resize(n+1);right.resize(n+1);
 for(int j=2;j<=n;j++){auto&v=left[j];v.resize(size_t(N)*(j-1));
 #pragma omp parallel for schedule(static)
 for(int i=0;i<N;i++)for(int a=0;a<j-1;a++)v[size_t(i)*(j-1)+a]=entry(keys[i],a,j-1,false);}
 for(int j=n-1;j<=n;j++){auto&v=right[j];v.resize(size_t(N)*(j-1));int c=z.size()-(n-j)-1;assert(first[c]==j-1); 
 #pragma omp parallel for schedule(static)
 for(int i=0;i<N;i++){auto k=keys[i];int b=-1;for(int a=0;a<n;a++)if(color(k,a)==c)b=a;assert(b>=0);int off=0;for(int a=0;a<n;a++)if(first[color(k,a)]<j-1)v[size_t(i)*(j-1)+off++]=entry(k,a,b,true);assert(off==j-1);}}
 cout<<"COSET n="<<n<<" N="<<N<<" sign="<<sgn<<endl;
 }
 void mult(int j,bool rt,const W*a,W*b){auto&v=rt?right[j]:left[j];assert(v.size()==size_t(N)*(j-1));if(!sgn){
 #pragma omp parallel for if(N>=20000) schedule(static)
 for(int i=0;i<N;i++){W x=0;auto*p=&v[size_t(i)*(j-1)];for(int k=0;k<j-1;k++)x=add5(x,a[p[k]]);b[i]=x;}}
 else{
 #pragma omp parallel for if(N>=20000) schedule(static)
 for(int i=0;i<N;i++){W x=0;auto*p=&v[size_t(i)*(j-1)];for(int k=0;k<j-1;k++){uint32_t u=p[k];W y=a[u&0x7fffffffu];x=(u>>31)?sub5(x,y):add5(x,y);}b[i]=x;}}}
};
// CRT on the set of ordinary contents available over a fixed parent word.
struct LocalCRT{int m[5]{},D;vector<int> f[5][8];LocalCRT(const set<int>&cs){for(int c:cs)m[mod5(c)]++;D=cs.size();vector<pair<int,int>> pairs;for(int r=0;r<5;r++)for(int a=0;a<m[r];a++)pairs.emplace_back(r,a);vector<vector<int>> A(D,vector<int>(2*D));for(int i=0;i<D;i++){auto[r,a]=pairs[i];for(int k=a;k<D;k++){int p=1;for(int t=a;t<k;t++)p=p*r%5;A[i][k]=binom(k,a)*p%5;}A[i][D+i]=1;}for(int i=0;i<D;i++){int j=i;while(j<D&&!A[j][i])j++;assert(j<D);swap(A[i],A[j]);int inv=inv5(A[i][i]);for(int&x:A[i])x=x*inv%5;for(int j=0;j<D;j++)if(j!=i){int q=A[j][i];for(int k=0;k<2*D;k++)A[j][k]=mod5(A[j][k]-q*A[i][k]);}}for(int i=0;i<D;i++){auto[r,a]=pairs[i];f[r][a].resize(D);for(int k=0;k<D;k++)f[r][a][k]=A[k][D+i];while(f[r][a].size()>1&&!f[r][a].back())f[r][a].pop_back();}}};
struct LocalStage{
 Module &M; int j,n,N,k;bool rt;const Plan&p;vector<LocalCRT> crts;vector<int> parents;vector<vector<W>> pw;vector<W>buf;
 LocalStage(Module &m,int stage,const Plan&p,const Plan*prev,string dir):M(m),j(stage<=m.n?stage:2*m.n+1-stage),n(m.n),N(m.N),k(stage),rt(stage>m.n),p(p),buf(N){map<string,set<int>> cs;ifstream f(dir+"/sectors"+to_string(stage)+".dat");int S;f>>S;assert(f);for(int t=0;t<S;t++){int b,c;string w;f>>b>>c>>w;assert(b==stage);auto&v=cs[w.substr(0,stage-1)];for(int x=0;x<c;x++)for(int i=0;i<b;i++){int a;f>>a;if(i==b-1)v.insert(a+w.back()-'0');}}assert(f);map<set<int>,int> lookup;vector<int> ids;int maxd=0;if(prev){for(auto&w:prev->word){auto it=cs.find(w);if(it==cs.end()){ids.push_back(-1);continue;}auto&v=it->second;auto [q,newone]=lookup.emplace(v,crts.size());if(newone)crts.emplace_back(v);ids.push_back(q->second);maxd=max(maxd,int(v.size()));}for(auto&e:prev->v)parents.push_back(ids[e.s]);}else{assert(stage==2);crts.emplace_back(cs.at("0"));parents={0};maxd=crts[0].D;}assert(parents.size()==size_t(p.nparent));pw.assign(maxd,vector<W>(N));}
 template<class C>void eval(int g,const W*a,C cb){int start=p.begin[g],end=p.begin[g+1];if(start==end)return;copy(a,a+N,pw[0].begin());int d=0;for(int h=start;h<end;h++){auto&e=p.v[h];assert(parents[e.parent]>=0);auto&c=crts[parents[e.parent]];assert(e.a<c.m[e.r]);d=max(d,int(c.f[e.r][e.a].size())-1);}for(int i=1;i<=d;i++)M.mult(j,rt,pw[i-1].data(),pw[i].data());for(int h=start;h<end;){int r=p.v[h].r,a=p.v[h].a,t=h;W mask=0;vector<array<W,5>>co(d+1);while(t<end&&p.v[t].r==r&&p.v[t].a==a){auto&e=p.v[t];int lane=e.parent%L;assert(!(mask>>lane&1));mask|=W(1)<<lane;auto&v=crts[parents[e.parent]].f[r][a];for(int u=0;u<(int)v.size();u++)co[u][v[u]]|=15ULL<<(4*lane);t++;}vector<tuple<const W*,int,W>>terms;for(int u=0;u<=d;u++){int num=0;for(int c=1;c<5;c++)num+=co[u][c]!=0;if(num==1){int c=1;while(!co[u][c])c++;W need=0;for(int b=0;b<L;b++)if(mask>>b&1)need|=15ULL<<(4*b);terms.emplace_back(pw[u].data(),c,co[u][c]==need?~W(0):co[u][c]);}else for(int c=1;c<5;c++)if(co[u][c])terms.emplace_back(pw[u].data(),c,co[u][c]);}
 #pragma omp parallel for if(N>=20000) schedule(static)
 for(int i=0;i<N;i++){W x=0;for(auto[v,c,mask]:terms)x=add5(x,mul5(v[i]&mask,c));buf[i]=x;}cb(h,t,mask,buf.data());h=t;}}
};
void probe(string dir,int n,int seed,int P,vector<int> sizes,int sign){Module m(sizes,sign);assert(m.n==n);int N=m.N;vector<unique_ptr<Plan>>plans(n+3);vector<unique_ptr<LocalStage>>st(n+3);vector<unique_ptr<Pack>>packs(n+3);for(int k=2;k<=n+2;k++){plans[k]=make_unique<Plan>(dir,k);st[k]=make_unique<LocalStage>(m,k,*plans[k],k>2?plans[k-1].get():nullptr,dir);}auto&q=*plans[n+2];ofstream o(dir+"/proj"+to_string(seed)+".bin",ios::binary|ios::trunc);assert(o);vector<int>buckets(N);for(int i=0;i<N;i++)buckets[i]=mix(uint64_t(i)+uint64_t(seed)*0x100000001b3ULL)&(P-1);int written=0;double start=omp_get_wtime();function<void(int,int,const W*)> eval=[&](int k,int g,const W*x){if(k==n+2){st[k]->eval(g,x,[&](int a,int b,W mask,const W*v){assert(a==written);vector<W>h(P);for(int i=0;i<N;i++)h[buckets[i]]=add5(h[buckets[i]],v[i]);vector<W>line(P/L);for(int z=a;z<b;z++){int lane=q.v[z].parent%L;assert(mask>>lane&1);fill(line.begin(),line.end(),0);for(int i=0;i<P;i++)line[i/L]|=W(digit(h[i],lane))<<(4*(i%L));o.write((const char*)line.data(),size_t(P/L)*sizeof(W));assert(o);written++;if(written%10000==0)cout<<"COSET progress "<<written<<"/"<<q.nout<<" sec="<<omp_get_wtime()-start<<endl;}});}else st[k]->eval(g,x,[&](int a,int b,W mask,const W*v){packs[k]->put(v,mask);});};for(int k=2;k<n+2;k++)packs[k]=make_unique<Pack>(N,[&,k](int g,const W*x){eval(k+1,g,x);});vector<W>x(N);mt19937_64 rng(seed);for(auto&v:x)v=rng()%5;eval(2,0,x.data());for(int k=2;k<n+2;k++){packs[k]->finish();assert(packs[k]->total==plans[k]->nout);}assert(written==q.nout);cout<<"COSET projected "<<written<<" sec="<<omp_get_wtime()-start<<endl;}
struct SparseRank{vector<pair<int,vector<W>>>rows;bool insert(vector<W>&v){int h=v.size()-1;while(h>=0){W x=v[h];if(!x){h--;continue;}int k=(63-__builtin_clzll(x))/4,p=L*h+k;auto it=find_if(rows.begin(),rows.end(),[&](auto&u){return u.first==p;});int a=digit(x,k);if(it==rows.end()){int inv=inv5(a);for(int j=0;j<=h;j++)v[j]=mul5(v[j],inv);rows.emplace_back(p,vector<W>(v.begin(),v.begin()+h+1));return true;}auto&u=it->second;for(int j=0;j<=h;j++)v[j]=sub5(v[j],mul5(u[j],a));}return false;}};
void rank_sparse(string dir,int n,int P,vector<int>seeds){Plan q(dir,n+2);int dim=P*seeds.size();vector<SparseRank>ranks(q.ns);vector<ifstream>files;for(int z:seeds){files.emplace_back(dir+"/proj"+to_string(z)+".bin",ios::binary);assert(files.back());}vector<W>line(dim/L);for(auto&e:q.v){for(int i=0;i<(int)seeds.size();i++){files[i].read((char*)(line.data()+i*P/L),size_t(P/L)*sizeof(W));assert(files[i]);}ranks[e.s].insert(line);}int rank=0,bad=0,active=0;vector<int> expected(q.ns);for(auto&e:q.v)expected[e.s]++;for(int i=0;i<q.ns;i++){if(!expected[i])continue;assert(expected[i]==q.count[i]);active++;rank+=ranks[i].rows.size();if((int)ranks[i].rows.size()!=expected[i]){bad++;cout<<"BAD "<<q.word[i]<<" "<<ranks[i].rows.size()<<"/"<<expected[i]<<endl;}}cout<<"RANK n="<<n<<" probes="<<seeds.size()<<" rank="<<rank<<"/"<<q.nout<<" bad_sectors="<<bad<<"/"<<active<<endl;}
int cosetmain(int argc,char**argv){assert(argc>=5);string cmd=argv[1],dir=argv[3];int n=atoi(argv[2]);if(cmd=="rank"){vector<int>s;for(int k=5;k<argc;k++)s.push_back(atoi(argv[k]));assert(!s.empty());rank_sparse(dir,n,atoi(argv[4]),s);}else{assert(cmd=="probe"&&argc==8);int seed=atoi(argv[4]),P=atoi(argv[5]);vector<int>sizes;for(char c:string(argv[6]))sizes.push_back(c-'0');assert(P%L==0&&(P&(P-1))==0);probe(dir,n,seed,P,sizes,atoi(argv[7]));}return 0;}

#ifndef COSET_NO_MAIN
int main(int argc,char**argv){return cosetmain(argc,argv);}
#endif
