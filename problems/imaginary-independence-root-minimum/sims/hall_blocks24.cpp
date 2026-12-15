#define main dag24_main
#include "hall_dag24.cpp"
#undef main
// Canonical rectangular bipartite incidence matrix with fixed column count.
// Row labels and column labels are independently permutable. Color refinement
// narrows the column permutations; sort the rows under each surviving labeling.
U bipcanon(D d,int k,int n){D a{},b{},col{};for(int j=0;j<n;j++)for(int i=0;i<k;i++)if(d[i]>>j&1)col[j]|=1<<i;
 int ca=1,cb=1;for(;;){array<array<int,9>,8> ra{},rb{};for(int i=0;i<k;i++){ra[i][0]=a[i];for(int j=0;j<n;j++)if(d[i]>>j&1)ra[i][1+b[j]]++;}for(int j=0;j<n;j++){rb[j][0]=b[j];for(int i=0;i<k;i++)if(d[i]>>j&1)rb[j][1+a[i]]++;}
 D ia{},ib{};iota(ia.begin(),ia.end(),0);iota(ib.begin(),ib.end(),0);sort(ia.begin(),ia.begin()+k,[&](int i,int j){return ra[i]<ra[j];});sort(ib.begin(),ib.begin()+n,[&](int i,int j){return rb[i]<rb[j];});int na=0,nb=0;for(int i=0;i<k;i++){if(i&&ra[ia[i]]!=ra[ia[i-1]])na++;a[ia[i]]=na;}for(int j=0;j<n;j++){if(j&&rb[ib[j]]!=rb[ib[j-1]])nb++;b[ib[j]]=nb;}if(na+1==ca&&nb+1==cb)break;ca=na+1;cb=nb+1;}
 D ix{};iota(ix.begin(),ix.end(),0);sort(ix.begin(),ix.begin()+n,[&](int i,int j){return b[i]<b[j];});U best=~U(0);int p[8];auto rec=[&](auto&&self,int s,int used)->void{if(s==n){D rows{};for(int i=0;i<k;i++)for(int j=0;j<n;j++)if(d[i]>>p[j]&1)rows[i]|=1<<j;sort(rows.begin(),rows.begin()+k);U code=0;for(int i=0;i<k;i++)code|=U(rows[i])<<(n*i);best=min(best,code);return;}int color=b[ix[s]];for(int j=0;j<n;j++)if(!(used>>j&1)&&b[j]==color){bool twin=false;for(int i=0;i<j;i++)if(!(used>>i&1)&&b[i]==color&&col[i]==col[j]){twin=true;break;}if(!twin){p[s]=j;self(self,s+1,used|(1<<j));}}};rec(rec,0,0);return best;}
// Rectangular strict-Hall condition; a final full square uses ordinary Hall
// on the full row subset and strict Hall on all proper nonempty subsets.
bool strict(D d,int k,int n){int dn[256]={};for(int S=1;S<(1<<k);S++){int b=S&-S;dn[S]=dn[S^b]|d[__builtin_ctz(b)];if(sz[dn[S]]<sz[S]+(sz[S]<n))return false;}return true;}
vector<U> library(int n){if(n==1)return {1};vector<U> keys{0};for(int k=1;k<=n;k++){unordered_set<U> next;for(U u:keys){D d=decode(u,n);for(int m=0;m<(1<<n);m++)if(sz[m]>=2){d[k-1]=m;if(strict(d,k,n))next.insert(bipcanon(d,k,n));}}keys.assign(next.begin(),next.end());sort(keys.begin(),keys.end());cerr<<"LIB "<<n<<" "<<k<<" "<<keys.size()<<"\n";}return keys;}
D diagonalize(D d,int n){int p[8];auto rec=[&](auto&&self,int i,int used)->bool{if(i==n)return true;for(int m=d[i]&~used;m;m&=m-1){p[i]=__builtin_ctz(m&-m);if(self(self,i+1,used|(m&-m)))return true;}return false;};assert(rec(rec,0,0));D a{};for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(d[i]>>p[j]&1)a[i]|=1<<j;return a;}

struct Block {int size; U code; D d;};
// Complete diagonal block products; cap<=6 arbitrary fully indecomposable blocks,
// and complete larger blocks. Include the same singleton in each partition.
int main(int argc,char**argv){init();assert(argc>=3);int q=atoi(argv[1]),cap=atoi(argv[2]);assert(q>=7&&q<=8&&cap>=1&&cap<=6);auto P=profiles(11-q);vector<Conditional>C;for(auto&p:P)C.push_back(conditioned(p,12-q,11-q));vector<Block> B;
for(int n=1;n<=q;n++){vector<U> keys;if(n<=cap)keys=library(n);else{U a=0;for(int i=0;i<n;i++)a|=U((1<<n)-1)<<(n*i);keys={a};}cerr<<"BLOCK "<<n<<" "<<keys.size()<<"\n";for(U k:keys)B.push_back({n,k,diagonalize(decode(k,n),n)});}
I gap=INT64_MAX,count=0;vector<int> open(P.size());array<I,12> stages{};map<vector<int>,array<I,5>> bysizes;vector<int> sizes;D d{};auto rec=[&](auto&&self,int lo,int used)->void{if(used==q){count++;Base X(d,q);int s=0;int m=X.test(P,gap,s,C);stages[s]++;auto&e=bysizes[sizes];e[0]++;for(int j=0;j<(int)P.size();j++)if(m>>j&1){open[j]++;e[j+1]++;}if(m){cout<<"OPEN "<<m;for(int i=0;i<q;i++)cout<<" "<<d[i];cout<<endl;}if(count%10000==0)cerr<<"PROGRESS "<<count<<"\n";return;}for(int k=lo;k<(int)B.size();k++){auto&b=B[k];if(used+b.size>q)break;sizes.push_back(b.size);for(int i=0;i<b.size;i++)d[used+i]=b.d[i]<<used;self(self,k,used+b.size);sizes.pop_back();}};rec(rec,0,0);
for(auto &[s,c]:bysizes){cout<<"PART";for(int x:s)cout<<" "<<x;cout<<" :";for(I x:c)cout<<" "<<x;cout<<"\n";}cout<<"BLOCK DONE "<<q<<" "<<cap<<" count="<<count<<" min="<<gap<<" open";for(int x:open)cout<<" "<<x;cout<<" stages";for(I x:stages)cout<<" "<<x;cout<<endl;}
