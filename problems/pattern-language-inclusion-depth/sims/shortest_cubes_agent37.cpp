#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;using U=uint32_t;using W=uint16_t;
int N=10, q[20],cnt[20],ln[20],lenm,kv;long long np=0, nt=0, nc=0, nnodes=0,good=0;long long byn[21]={}, tests[21]={},cubes[21]={};
vector<int> psol;bool found=false;int maxw=0;
// Exact search for a Boolean equality cube with at least k independent bits.
// A variable block is a nonempty coordinate subset, all of whose bits are equal.
// Remaining positions are either disjoint variable blocks or fixed bits.
bool cube(const vector<W>&S,int n,int k,const vector<int>&pos,int var,vector<int>&pat){
 nnodes++;
 if(k<=0){if(S.empty())return false;for(int i=0;i<n;i++)pat[pos[i]]=(S[0]>>i)&1;return true;}
 if(n<k||S.size()<(1u<<k))return false;
 if(S.size()==(1u<<n)){for(int i=0;i<n;i++)pat[pos[i]]=var+i;return true;}
 if(n==k)return false;
 U all=(1u<<n)-1;
 // Pick a coordinate of least smaller marginal to reduce branching.
 int ones[20]={};for(W w:S)for(U t=w;t;t&=t-1)ones[__builtin_ctz(t)]++;
 int j=0;for(int i=1;i<n;i++)if(min(ones[i],int(S.size())-ones[i])<min(ones[j],int(S.size())-ones[j]))j=i;
 U jb=1u<<j,rest=all^jb;
 // A constant branch is possible only if it retains at least 2^k words.
 vector<int> pnew;for(int i=0;i<n;i++)if(i!=j)pnew.push_back(pos[i]);
 for(int c=0;c<2;c++)if((c?ones[j]:int(S.size())-ones[j])>=(1u<<k)){
  vector<W> V;V.reserve(S.size());for(W w:S)if(bool(w&jb)==bool(c))V.push_back(_pext_u32(w,rest));pat[pos[j]]=c;if(cube(V,n-1,k,pnew,var,pat))return true;
 }
 if(min(ones[j],int(S.size())-ones[j])<(1u<<(k-1)))return false;
 vector<unsigned char> present(1u<<n);for(W w:S)present[w]=1;
 // All possible blocks containing j. A block of b positions costs b-1 dimensions.
 // It cannot have b>n-k+1.
 for(U sub=rest;;sub=(sub-1)&rest){U b=sub|jb;int sz=__builtin_popcount(b);if(sz<=n-k+1){U remain=all^b;vector<W> V;V.reserve(S.size()/2);for(W w:S)if(!(w&b)&&present[w|b])V.push_back(_pext_u32(w,remain));if(V.size()>=(1u<<(k-1))){vector<int> pp;for(int i=0;i<n;i++){if(b>>i&1)pat[pos[i]]=var;else pp.push_back(pos[i]);}if(cube(V,n-sz,k-1,pp,var+1,pat))return true;}}if(!sub)break;}
 return false;
}
void lang_rec(int i,int rem,int n,vector<unsigned char>&L){if(i==kv){if(rem)return;int vmask[20]={},base=0,pos=0,off[20],tot=0;for(int k=0;k<kv;k++){off[k]=tot;tot+=ln[k];}for(int j=0;j<lenm;j++){int t=q[j];if(t<2){base|=t<<pos;pos++;}else{int k=t-2;for(int a=0;a<ln[k];a++)vmask[off[k]+a]|=1<<pos++;}}assert(pos==n);U w=base;L[w]=1;for(U s=1;s<(1u<<tot);s++){w^=vmask[__builtin_ctz(s)];L[w]=1;}return;}for(int x=0;cnt[i]*x<=rem;x++){ln[i]=1+x;lang_rec(i+1,rem-cnt[i]*x,n,L);}}
// Simple counting upper bound, sum over all length allocations of number of substitutions.
long long bound_rec(int i,int rem,int add){if(i==kv)return rem?0:(1ll<<add);long long s=0;for(int x=0;cnt[i]*x<=rem;x++)s+=bound_rec(i+1,rem-cnt[i]*x,add+x);return s;}
bool canonical(){// quotient by global terminal complement and reversal
 int first=-1;for(int i=0;i<lenm;i++)if(q[i]<2){first=q[i];break;}if(first==1)return false;int r[20],map[20];fill(map,map+20,-1);int v=2,flip=0;for(int i=lenm-1;i>=0;i--)if(q[i]<2){flip=q[i];break;}for(int i=0;i<lenm;i++){int t=q[lenm-1-i];if(t<2)r[i]=t^flip;else{if(map[t]<0)map[t]=v++;r[i]=map[t];}}return !lexicographical_compare(r,r+lenm,q,q+lenm);}
void eval(){if(!canonical())return;np++;byn[lenm]++;int c=0;for(int i=0;i<lenm;i++)c+=q[i]<2;int R=lenm-c-kv;if(!R)return;for(int d=1;d<=min(R,N-lenm);d++){int n=lenm+d,k=kv+2*d;if(k>n-c)continue;long long b=bound_rec(0,d,kv);if(b<(1ll<<k))continue;nt++;tests[n]++;vector<unsigned char>L(1u<<n);lang_rec(0,d,n,L);vector<W>S;for(U w=0;w<L.size();w++)if(L[w])S.push_back(w);if(S.size()<(1u<<k))continue;nc++;cubes[n]++;vector<int> pos(n),p(n,-1);iota(pos.begin(),pos.end(),0);if(cube(S,n,k,pos,2,p)){good++;cout<<"candidate n="<<n<<" k="<<k<<" q=";for(int i=0;i<lenm;i++)cout<<q[i]<<',';cout<<" p=";for(int t:p)cout<<t<<',';cout<<" size="<<S.size()<<"\n";cout.flush();if(good>=1000){cerr<<"1000 candidates stopping\n";exit(0);}}}}
void gen(int i,int k){if(i==lenm){kv=k;eval();return;}for(int t=0;t<=k+2;t++){q[i]=t;if(t<2)gen(i+1,k);else{cnt[t-2]++;gen(i+1,k+(t==k+2));cnt[t-2]--;}}}
int main(int argc,char**argv){if(argc>1)N=atoi(argv[1]);int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):N-1;for(lenm=lo;lenm<=hi;lenm++){gen(0,0);cerr<<"m="<<lenm<<" patterns="<<np<<" tests="<<nt<<" cubechecks="<<nc<<" nodes="<<nnodes<<" candidates="<<good<<"\n";}for(int n=1;n<=N;n++)cerr<<n<<" "<<byn[n]<<" "<<tests[n]<<" "<<cubes[n]<<"\n";}
