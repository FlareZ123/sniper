// Independent exact finite search for a^(a+b)+b^(b+c)=c^(c+a).
// C++17, GNU/Clang __int128, OpenMP optional. No floating-point arithmetic.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using U=__uint128_t;
using I=__int128_t;
constexpr int N=400000,D=46500;
constexpr U S=U(1)<<86;
constexpr I E=4096, ERR=I(4)*N*E;
static U L[N+1];
static U logunit(U a,U b){
    assert(b>0&&3*a<=b);
    // Recurrence uses exact a^2/b^2 rather than a rounded ratio.
    U x=S*a/b, sum=0;
    for(int j=0;j<32;j++){sum+=x/(2*j+1);x=x*a*a/(b*b);}
    return 2*sum;
}
static void build(){U l2=logunit(1,3);int k=0,p=1;for(int n=1;n<=N;n++){
    if(n==2*p){p*=2;k++;}
    L[n]=k*l2+logunit(n-p,n+p);assert(200*(k+1)<E);
}}
static I floorq(I a,I b){assert(b>0);return a/b-(a%b<0);}
static I ceilq(I a,I b){return -floorq(-a,b);}
static I tolerance(int m,int k){U p=1;for(int j=0;j<k;j++){if(p>2*S/U(m))return ERR+1;p*=m;}return ERR+I((2*S+p-1)/p);}
static I t(int m,int k){return I(2*m+k)*(I(L[m+k])-I(L[m]));}
static I phi(int m,int k,int l){return I(l)*I(L[m+k])-t(m,k);}
struct Result{uint64_t nodes=0,leaves=0,near=0;std::vector<std::tuple<int,int,int>> candidates;};
// Recursively split a rectangle of (m,l). True Phi is increasing in
// both variables. Any possible solution in this rectangle forces
// Phi(lo,l)<=delta(lo,k), Phi(hi,l)>=-delta(lo,k), so intersect l.
// This does not assume the rounded Phi is monotone.
static void visit(int k,int lo,int hi,int l0,int l1,Result& R){
    R.nodes++;
    if(lo>hi||l0>l1)return;
    I T=tolerance(lo,k);
    l0=int(std::max(I(l0),ceilq(t(hi,k)-T,I(L[hi+k]))));
    l1=int(std::min(I(l1),floorq(t(lo,k)+T,I(L[lo+k]))));
    if(l0>l1)return;
    lo=std::max(lo,l0+2);
    l1=std::min(l1,hi-2);
    if(lo>hi||l0>l1)return;
    if(lo==hi){R.leaves++;for(int l=l0;l<=l1;l++)if(phi(lo,k,l)>=-tolerance(lo,k)&&phi(lo,k,l)<=tolerance(lo,k)){R.near++;R.candidates.emplace_back(k,l,lo);}return;}
    int mid=lo+(hi-lo)/2;
    visit(k,lo,mid,l0,l1,R);visit(k,mid+1,hi,l0,l1,R);
}
int main(){build();uint64_t nodes=0,leaves=0,near=0;std::vector<std::tuple<int,int,int>> C;
#pragma omp parallel for schedule(dynamic,8) reduction(+:nodes,leaves,near)
 for(int k=1;k<=D;k++){
    Result R;visit(k,std::max(2,(k+7)/8),N-k,1,N-k-2,R);
    nodes+=R.nodes;leaves+=R.leaves;near+=R.near;
#pragma omp critical
    C.insert(C.end(),R.candidates.begin(),R.candidates.end());
 }
 std::sort(C.begin(),C.end());std::cout<<"N="<<N<<" D="<<D<<" nodes="<<nodes<<" leaves="<<leaves<<" near="<<near<<"\n";
 for(auto [k,l,m]:C)std::cout<<k<<" "<<l<<" "<<m<<"\n";
}
