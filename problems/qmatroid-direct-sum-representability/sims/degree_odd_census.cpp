/* Exact first-odd equal-height binary ratio census. Build with
   g++ -O3 -march=native -fopenmp -std=c++17 degree_odd_census.cpp -o census
   census 11 (or census 9 to reproduce the known smaller exclusion).
   BMI2 pext/pdep implement literal selection of free RREF bits. */
#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std; using U=uint32_t;using L=uint64_t;
int m,n,D,Q,G,mod,O;vector<vector<uint16_t>> mul;vector<int> inv,logv,powv,orb;
int deg(U x){return x?31-__builtin_clz(x):-1;}
int remp(U a,U b){while(a&&deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
int times(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=mod;}return z;}
bool irreducible(int p){for(int h=2;deg(h)<=m/2;h++)if(!remp(p,h))return false;return true;}
struct Pattern{U mask=0; int size=0; U off=0, len=0;vector<int> piv; vector<U> free;vector<int> shift;};
vector<Pattern> pat; vector<int> patidx;
U total=0;
void init_patterns(){patidx.assign(1u<<D,-1);for(U mask=0;mask<(1u<<D);mask++)if(__builtin_popcount(mask)==n-1){Pattern p;p.mask=mask;p.off=total;for(int j=0;j<D;j++)if(mask&(1u<<j)){p.piv.push_back(j);U f=((1u<<D)-1)&~((1u<<(j+1))-1)&~mask;p.free.push_back(f);p.shift.push_back(p.size);p.size+=__builtin_popcount(f);}p.len=1u<<p.size;total+=p.len;patidx[mask]=pat.size();pat.push_back(p);}}
using Basis=array<uint16_t,6>;
Basis decode(const Pattern&p,U k){Basis a{};a[0]=1;for(int i=0;i<n-1;i++)a[i+1]=((1u<<p.piv[i])|_pdep_u32(k>>p.shift[i],p.free[i]))<<1;return a;}
U encode(const Basis&a,int scalar){U rows[14]={},mask=0;for(int j=0;j<n;j++){U x=mul[scalar][a[j]]>>1;while(x){int h=__builtin_ctz(x);if(rows[h])x^=rows[h];else{rows[h]=x;mask|=1u<<h;break;}}}assert(__builtin_popcount(mask)==n-1);const auto&p=pat[patidx[mask]];U k=0;for(int j=n-2;j>=0;j--){int h=p.piv[j];U x=rows[h];for(int i=0;i<j;i++)if(rows[p.piv[i]]&(1u<<h))rows[p.piv[i]]^=x;k|=_pext_u32(x,p.free[j])<<p.shift[j];}assert(k<p.len);return p.off+k;}
vector<uint16_t> span(const Basis&a){vector<uint16_t>S(1<<n);for(int j=0;j<n;j++)for(int i=0;i<(1<<j);i++)S[i+(1<<j)]=S[i]^a[j];return S;}
struct Mask{L w[6]={};void set(int i){w[i>>6]|=1ull<<(i&63);}bool get(int i)const{return (w[i>>6]>>(i&63))&1;}int size()const{int s=0;for(L x:w)s+=__builtin_popcountll(x);return s;}bool intersects(const Mask&b)const{return (w[0]&b.w[0])||(w[1]&b.w[1])||(w[2]&b.w[2])||(w[3]&b.w[3])||(w[4]&b.w[4])||(w[5]&b.w[5]);}};
vector<Mask> masks;vector<Basis> bases;vector<U> reps;vector<L> seen;
bool get(U x){return (seen[x>>6]>>(x&63))&1;}void mark(U x){assert(!get(x));seen[x>>6]|=1ull<<(x&63);}
Mask ratio_mask(const vector<uint16_t>&S){Mask R;for(int i=1;i<(int)S.size();i++)for(int j=i+1;j<(int)S.size();j++)if(j<(i^j)){int e=logv[S[i]]-logv[S[j]];if(e<0)e+=G;R.set(orb[e]);}return R;}
void print_basis(const Basis&a){for(int i=0;i<n;i++)cerr<<" "<<a[i];}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):11;assert(m==9||m==11);n=(m-1)/2;D=m-1;Q=1<<m;G=Q-1;for(mod=Q+1;!irreducible(mod);mod+=2){};mul.resize(Q,vector<uint16_t>(Q));inv.resize(Q);for(int a=1;a<Q;a++)for(int b=1;b<Q;b++){mul[a][b]=times(a,b);if(mul[a][b]==1)inv[a]=b;}
 int gen=2;for(;;gen++){int a=1,l=0;do{a=mul[a][gen];l++;}while(a!=1);if(l==G)break;}logv.assign(Q,-1);powv.resize(G);int a=1;for(int e=0;e<G;e++){assert(logv[a]<0);logv[a]=e;powv[e]=a;a=mul[a][gen];}assert(a==1);
 orb.assign(G,-1);O=0;for(int e=1;e<G;e++)if(orb[e]<0){int x=powv[e],y=x^1;set<int>s={x,y,inv[x],inv[y],inv[x]^1,inv[y]^1};assert(s.size()==6);for(int z:s){assert(z!=0&&z!=1&&orb[logv[z]]<0);orb[logv[z]]=O;}O++;}assert(O==(G-1)/6&&O<=384);
 init_patterns();seen.resize((total+63)/64);cerr<<"m="<<m<<" n="<<n<<" modulus="<<mod<<" primitive="<<gen<<" ratio orbits="<<O<<" normalized spaces="<<total<<"\n";
 vector<uint64_t>hist(O+1);uint64_t covered=0;for(const Pattern&p:pat)for(U k=0;k<p.len;k++){U id=p.off+k;if(get(id))continue;Basis a=decode(p,k);assert(encode(a,1)==id);reps.push_back(masks.size());for(int j=0;j<m;j++){
   U id2=encode(a,1);if(get(id2)){assert(j>0);break;}
   auto S=span(a);assert(S[1]==1);for(int i=1;i<(1<<n);i++){assert(S[i]!=0);mark(encode(a,inv[S[i]]));covered++;}
   Mask R=ratio_mask(S);hist[R.size()]++;masks.push_back(R);bases.push_back(a);
   for(int i=0;i<n;i++)a[i]=mul[a[i]][a[i]];
 }if(reps.size()%10000==0)cerr<<"enumerated "<<reps.size()<<" Frobenius families, "<<masks.size()<<" scalar classes\n";}
 assert(covered==total);assert(masks.size()*(uint64_t)((1<<n)-1)==total);cerr<<"CENSUS scalar="<<masks.size()<<" frobenius="<<reps.size()<<" normalized="<<covered<<"\n";for(int i=0;i<=O;i++)if(hist[i])cerr<<"ratio classes "<<i<<": "<<hist[i]<<"\n";
 size_t blocks=(masks.size()+63)/64;vector<vector<L>> absent(O,vector<L>(blocks,~0ull));vector<int> freq(O);for(U j=0;j<masks.size();j++)for(int k=0;k<O;k++)if(masks[j].get(k)){absent[k][j>>6]&=~(1ull<<(j&63));freq[k]++;}if(masks.size()%64)for(int k=0;k<O;k++)absent[k].back()&=(1ull<<(masks.size()%64))-1;
 vector<int> order(O);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return freq[a]>freq[b];});
 atomic<bool> found(false);atomic<uint64_t> done(0),survivors(0);U wa=0,wb=0;double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,64)
 for(size_t h=0;h<reps.size();h++){
 if(found.load(memory_order_relaxed))continue;
 U i=reps[h];const Mask&R=masks[i];vector<const L*> p;for(int k:order)if(R.get(k))p.push_back(absent[k].data());assert(p.size()>=16);
 uint64_t count=0;
 // Every disjoint candidate survives each absent-orbit filter; the last test is literal full mask intersection.
 for(size_t j=0;j<blocks;j++){
   L v=p[0][j]&p[1][j]&p[2][j]&p[3][j]&p[4][j]&p[5][j]&p[6][j]&p[7][j];
   if(!v)continue;for(int k=8;k<min((int)p.size(),24)&&v;k++)v&=p[k][j];
   while(v){int bit=__builtin_ctzll(v);v&=v-1;U b=(j<<6)+bit;assert(b<masks.size());count++;if(!R.intersects(masks[b])){
       #pragma omp critical
       {if(!found){wa=i;wb=b;found=true;}}break;}}
   if(found.load(memory_order_relaxed))break;
 }
 survivors.fetch_add(count,memory_order_relaxed);auto t=done.fetch_add(1,memory_order_relaxed)+1;if(t%1000==0){
 #pragma omp critical
 cerr<<"queries "<<t<<"/"<<reps.size()<<" survivors="<<survivors<<" secs="<<omp_get_wtime()-start<<"\n";}
 }
 if(found){cerr<<"YES basis A";print_basis(bases[wa]);cerr<<" basis B";print_basis(bases[wb]);cerr<<"\n";return 0;}
 assert(done==reps.size());cerr<<"NO all "<<done<<" queries exhausted, full-mask survivors "<<survivors<<", elapsed "<<omp_get_wtime()-start<<" seconds\n";
}
