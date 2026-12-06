/* Independent degree-eleven census: high-pivot RREF, lexicographic normalized
   element-set representatives, direct field division, mask-Frobenius reduction.
   Build: g++ -O3 -march=native -fopenmp -std=c++17 degree11_independent.cpp -o check11
   Run: OMP_NUM_THREADS=3 ./check11 [maximum number of common ratio orbits to test]
   The default (1) is a complete test of 0- or 1-orbit overlap. */
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using L=uint64_t;using U=uint32_t;
constexpr int m=11,n=5,Q=2048,O=341,MOD=2053;
uint16_t M[Q][Q],I[Q],oid[Q],sqoid[O];
int deg(U x){return x?31-__builtin_clz(x):-1;}
int remp(U a,U b){while(a&&deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=MOD;}return z;}
struct Mask{L a[6]={};void set(int p){a[p/64]|=1ull<<(p%64);}bool get(int p)const{return (a[p/64]>>(p%64))&1;}int size()const{int s=0;for(L x:a)s+=__builtin_popcountll(x);return s;}int overlap(const Mask&b)const{int s=0;for(int k=0;k<6;k++)s+=__builtin_popcountll(a[k]&b.a[k]);return s;}bool operator<(const Mask&b)const{for(int j=5;j>=0;j--)if(a[j]!=b.a[j])return a[j]<b.a[j];return false;}Mask square()const{Mask b;for(int j=0;j<6;j++){L w=a[j];while(w){int p=64*j+__builtin_ctzll(w);w&=w-1;b.set(sqoid[p]);}}return b;}};
using Basis=array<uint16_t,n>;using Span=array<uint16_t,1<<n>;
vector<Mask> masks;vector<Basis> bases;vector<U> reps;uint64_t normalized=0;array<uint64_t,O+1> hist{};
void process(const Basis&B){normalized++;Span S{};for(int i=0;i<n;i++)for(int j=0;j<(1<<i);j++)S[(1<<i)+j]=S[j]^B[i];
 // High pivots in increasing order imply this is already the sorted span.
 assert(S[1]==1 && S[31]>S[30]);int top=S[31];
 // Compare every scalar-normalized element set to S, first by largest element.
 // If equal compare full descending sorted lists; only the unique minimum survives.
 for(int i=2;i<32;i++){
   const auto&row=M[I[S[i]]];int maxx=0;Span T{};bool larger=false;
   for(int j=31;j>=1;j--){int z=row[S[j]];if(z>top){larger=true;break;}T[j]=z;maxx=max(maxx,z);}
   if(larger)continue;if(maxx<top)return;sort(T.begin(),T.end());
   if(lexicographical_compare(T.rbegin(),T.rend(),S.rbegin(),S.rend()))return;
 }
 Mask R;for(int i=1;i<32;i++){const auto&row=M[I[S[i]]];for(int j=i+1;j<32;j++)R.set(oid[row[S[j]]]);}
 hist[R.size()]++;U id=masks.size();masks.push_back(R);bases.push_back(B);
 Mask Z=R;for(int k=1;k<m;k++){Z=Z.square();if(Z<R)return;}reps.push_back(id);
}
void generate(Basis&B,const vector<int>&piv,int j){if(j==4){process(B);return;}int p=piv[j];vector<int>free;for(int i=1;i<p;i++)if(find(piv.begin(),piv.end(),i)==piv.end())free.push_back(i);for(U x=0;x<(1u<<free.size());x++){U b=1u<<p;for(int k=0;k<(int)free.size();k++)if(x&(1u<<k))b^=1u<<free[k];B[j+1]=b;generate(B,piv,j+1);}}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):1;assert(limit>=0&&limit<=4);
 for(int h=2;deg(h)<=5;h++)assert(remp(MOD,h));for(int a=1;a<Q;a++)for(int b=1;b<Q;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}
 fill(oid,oid+Q,65535);int o=0;for(int x=2;x<Q;x++)if(oid[x]==65535){set<int>s={x,x^1,I[x],I[x^1],I[x]^1,I[x^1]^1};assert(s.size()==6);for(int y:s){assert(y>1&&oid[y]==65535);oid[y]=o;}o++;}assert(o==O);for(int x=2;x<Q;x++)sqoid[oid[x]]=oid[M[x][x]];
 Basis B{1};double start=omp_get_wtime();for(int a=1;a<=7;a++)for(int b=a+1;b<=8;b++)for(int c=b+1;c<=9;c++)for(int d=c+1;d<=10;d++)generate(B,{a,b,c,d},0);assert(normalized==53743987&&masks.size()==1733677);cerr<<"CENSUS normalized="<<normalized<<" scalar="<<masks.size()<<" mask-Frobenius reps="<<reps.size()<<" secs="<<omp_get_wtime()-start<<"\n";for(int k=0;k<=O;k++)if(hist[k])cerr<<"ratio classes "<<k<<": "<<hist[k]<<"\n";
 size_t blocks=(masks.size()+63)/64;vector<vector<L>> miss(O,vector<L>(blocks));vector<int>freq(O);for(U j=0;j<masks.size();j++)for(int k=0;k<O;k++)if(masks[j].get(k))freq[k]++;else miss[k][j/64]|=1ull<<(j%64);vector<int>order(O);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return freq[a]>freq[b];});
 // Pigeonhole: if overlap <= limit, among limit+1 disjoint selected groups
 // there is a group with no overlap. Full popcount checks every survivor.
 atomic<int> best(1000);U wa=0,wb=0;atomic<uint64_t> processed(0),survivors(0);start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,64)
 for(size_t h=0;h<reps.size();h++){
   U i=reps[h];const Mask&R=masks[i];vector<int>p;for(int k:order)if(R.get(k))p.push_back(k);int groups=limit+1,width=min(24,(int)p.size()/groups);assert(width>=8);uint64_t count=0;
   for(int g=0;g<groups;g++){vector<const L*>v;for(int j=0;j<width;j++)v.push_back(miss[p[g+j*groups]].data());for(size_t j=0;j<blocks;j++){
     L x=v[0][j]&v[1][j]&v[2][j]&v[3][j]&v[4][j]&v[5][j]&v[6][j]&v[7][j];for(int k=8;k<width&&x;k++)x&=v[k][j];while(x){int l=__builtin_ctzll(x);x&=x-1;U b=(j<<6)+l;assert(b<masks.size());count++;int c=R.overlap(masks[b]);if(c<best){
       #pragma omp critical
       {if(c<best){best=c;wa=i;wb=b;cerr<<"best observed overlap "<<c<<"\n";}}
     }}
   }}survivors+=count;auto z=++processed;if(z%10000==0){
   #pragma omp critical
   cerr<<"queries "<<z<<"/"<<reps.size()<<" survivors="<<survivors<<" secs="<<omp_get_wtime()-start<<"\n";}
 }
 assert(processed==reps.size());cerr<<"EXHAUSTED "<<processed<<" queries and "<<survivors<<" full-mask candidates, minimum observed overlap "<<best<<" ratio orbits\n";if(best<=limit){cerr<<"SHARP "<<best<<" basis A";for(int a:bases[wa])cerr<<" "<<a;cerr<<" basis B";for(int b:bases[wb])cerr<<" "<<b;cerr<<"\n";}else cerr<<"NO overlap <= "<<limit<<"\n";
}
