// Exact first derivative at q=-1 in every parity class of the full narrow MAK lattice.
// Compile in the same directory as rank_orbit_parity80.cpp.
#define main rank_orbit_main
#include "rank_orbit_parity80.cpp"
#undef main
#include <climits>
#include <map>
using I=int64_t;
using R=array<I,33>;
struct Lift {U r;array<V,32>b{};};
// Format of A67 moment lift file: count, row count; records r, augmented GF2 rows.
vector<Lift> load_lifts(const string&name){ifstream f(name,ios::binary);assert(f);U n,m;f.read((char*)&n,4);f.read((char*)&m,4);assert(f&&m==32);vector<Lift> v(n);for(auto&c:v){f.read((char*)&c.r,4);f.read((char*)c.b.data(),8*32);}assert(f&&f.peek()==EOF);assert(is_sorted(v.begin(),v.end(),[](auto&a,auto&b){return a.r<b.r;}));return v;}
void save_lifts(const string&name,const vector<Lift>&v){ofstream f(name,ios::binary);U n=v.size(),m=32;f.write((char*)&n,4);f.write((char*)&m,4);for(auto&c:v){f.write((char*)&c.r,4);f.write((char*)c.b.data(),8*32);}assert(f);}
bool add(Lift&l,V x){for(int i=31;i>=0;i--)if(x>>i&1){if(l.b[i])x^=l.b[i];else{l.b[i]=x;return true;}}return x==0;}
struct Embed{array<int,32> u{},v{},p{};Embed(){auto A=sums(4),B=sums(5);I det=A[0]*B[8]-A[8]*B[0];assert(det);int j=0;for(int i=0;i<34;i++)if(i!=0&&i!=8){I a=-A[i]*B[8]+A[8]*B[i],b=-A[0]*B[i]+A[i]*B[0];assert(a%det==0&&b%det==0);u[j]=a/det;v[j]=b/det;p[j]=i;j++;}assert(j==32);}};
struct Record{U key;array<int8_t,35> w;};
Record record(const Word&w,const Model&M,const Span&s,U base){array<int,50> f{};for(auto a:M.occ)f[a.o+typ(w[a.i],w[a.j],w[a.k])]++;f[48+(w[0]>w[M.n-1])]++;int m=mak(w,M.n),sign=m&1?-1:1;Record r;r.key=s.encode(M.eval(w)^base);for(int i=0;i<34;i++){assert(f[piv[i]]<=127);r.w[i]=sign*f[piv[i]];}assert(m<=127);r.w[34]=sign*m;return r;}
// Signed coefficient vector in raw pivot coordinates, then transform exactly to x.
R embed(const array<I,35>&a,const Embed&E){R b{};for(int j=0;j<32;j++)b[j]=a[E.p[j]]+a[0]*E.u[j]+a[8]*E.v[j];b[32]=a[34];return b;}
I signed32(U x){return x<=INT32_MAX?I(x):I(x)-I(V(1)<<32);}
// For each affine frequency, compute all 35 weighted Fourier coefficients.
vector<R> equations(int n,const vector<Lift>&v,vector<U>&keys,vector<U>&index,bool forceWht){double st=omp_get_wtime();Model M(n);Embed E;Word w{};iota(w.begin(),w.begin()+n,0);U base=M.eval(w);Span s=affine_span(M,base);int rank=s.b.size();assert(rank<=28);LUT L=eval_lut(s);keys.clear();for(auto&c:v)keys.push_back(L(c.r));sort(keys.begin(),keys.end());keys.erase(unique(keys.begin(),keys.end()),keys.end());index.clear();for(auto&c:v){U q=L(c.r);auto it=lower_bound(keys.begin(),keys.end(),q);assert(it!=keys.end()&&*it==q);index.push_back(it-keys.begin());}
 vector<Record> rec;rec.reserve(fact(n));do{rec.push_back(record(w,M,s,base));}while(next_permutation(w.begin(),w.begin()+n));cerr<<"S"<<n<<" rank "<<rank<<" frequencies "<<keys.size()<<" records "<<rec.size()<<" prep sec "<<omp_get_wtime()-st<<'\n';
 vector<array<I,35>> raw(keys.size());
 if(n<=8&&!forceWht){ // Direct sparse transform for small support.
  #pragma omp parallel for schedule(static)
  for(size_t t=0;t<keys.size();t++){auto&out=raw[t];U q=keys[t];array<int,40> sum{};for(const auto&a:rec){int sign=__builtin_parity(q&a.key)?-1:1;for(int j=0;j<35;j++)sum[j]+=sign*a.w[j];}for(int j=0;j<35;j++)out[j]=sum[j];}
 }else{ // Exact mod 2^32 WHT, with checked signed representative bound.
  assert(fact(n)*V(n*(n-1)/2)<V(1)<<31);
  vector<U> f(size_t(1)<<rank);for(int j=0;j<35;j++){fill(f.begin(),f.end(),0);I l1=0;for(auto&a:rec){f[a.key]+=U(int(a.w[j]));l1+=abs(int(a.w[j]));}assert(l1< (I(1)<<31));wht(f);for(size_t i=0;i<keys.size();i++){raw[i][j]=signed32(f[keys[i]]);assert(abs(raw[i][j])<=l1);}cerr<<"  column "<<j<<" sec "<<omp_get_wtime()-st<<'\n';}
 }
 vector<R> rows;rows.reserve(raw.size());for(auto&a:raw)rows.push_back(embed(a,E));return rows;
}
I div_primitive(R&a){I g=0;for(int j=0;j<32;j++)g=gcd(g,a[j]);if(!g)return a[32]? -1:0;if(a[32]%g)return -1;for(auto&z:a)z/=g;return g;}
// Write the exact coefficient rows for the current frequencies, and the per-residue index.
void save_eq(const string&name,const vector<Lift>&v,const vector<R>&rows,const vector<U>&idx){ofstream f(name,ios::binary);U n=v.size(),m=rows.size();f.write((char*)&n,4);f.write((char*)&m,4);for(auto&a:rows)f.write((char*)a.data(),sizeof(I)*33);for(size_t i=0;i<v.size();i++){f.write((char*)&v[i].r,4);f.write((char*)&idx[i],4);}assert(f);}
int main(int argc,char**argv){setup();assert(argc>=4);int start=stoi(argv[1]),last=stoi(argv[2]);assert(4<=start&&start<=last&&last<=10);string input=argv[3];bool forceWht=argc>4;vector<Lift> v;if(input.find("lifts")!=string::npos)v=load_lifts(input);else{auto r=load(input);for(auto x:r)v.push_back({x,{}});}for(int n=start;n<=last;n++){vector<U>keys,idx;auto rows=equations(n,v,keys,idx,forceWht);save_eq("signed_deriv80_"+to_string(n)+".bin",v,rows,idx);vector<R> norm=rows;vector<I> gcds;for(auto&a:norm)gcds.push_back(div_primitive(a));size_t k=0,ng=0,np=0,nl=0,nz=0;for(size_t i=0;i<v.size();i++){auto c=v[i];auto& a=norm[idx[i]];I g=gcds[idx[i]];if(g<0){ng++;continue;}if(g==0){nz++;v[k++]=c;continue;}I rhs=-a[32];U q=0;for(int j=0;j<32;j++){if(c.r>>j&1)rhs-=a[j];if(a[j]&1)q|=U(1)<<j;}assert(q);if(rhs%2){np++;continue;}if(!add(c,V(q)|(V((rhs/2)&1)<<32))){nl++;continue;}v[k++]=c;}v.resize(k);map<int,int>ranks;for(auto&c:v){int r=0;for(auto x:c.b)r+=x!=0;ranks[r]++;}cerr<<"S"<<n<<" gcd reject "<<ng<<" parity reject "<<np<<" lift reject "<<nl<<" zero row "<<nz<<" pass "<<k<<" ranks";for(auto[r,c]:ranks)cerr<<' '<<r<<':'<<c;cerr<<'\n';save_lifts("signed_deriv_lifts80_"+to_string(n)+".bin",v);vector<U> r;for(auto&c:v)r.push_back(c.r);save("signed_deriv_parity80_"+to_string(n)+".bin",r);}
 cerr<<"PASS "<<v.size()<<"\n";
}
