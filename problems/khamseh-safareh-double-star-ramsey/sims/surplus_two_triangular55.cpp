// Exact small-dimensional triangular active-row determinant certificate.
// C++17, standard library only.  See surplus-two-effective-gaps-agent55.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using I = std::int64_t;
using V = std::array<I,5>;
using Rows = std::vector<V>;
int n;
V cap;
Rows extreme, actual, basis;
I best;
std::set<V> keep;
I dot(const V& a,const V& b){I s=0;for(int j=0;j<n;++j)s+=a[j]*b[j];return s;}
I d3(I a,I b,I c,I d,I e,I f,I g,I h,I i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
I d4(const V& a,const V& b,const V& c,const V& d,const std::array<int,4>&j){
    int x=j[0],y=j[1],z=j[2],w=j[3];
    return a[x]*d3(b[y],b[z],b[w],c[y],c[z],c[w],d[y],d[z],d[w])
         - a[y]*d3(b[x],b[z],b[w],c[x],c[z],c[w],d[x],d[z],d[w])
         + a[z]*d3(b[x],b[y],b[w],c[x],c[y],c[w],d[x],d[y],d[w])
         - a[w]*d3(b[x],b[y],b[z],c[x],c[y],c[z],d[x],d[y],d[z]);
}
V cofactor(const Rows& a){
    V co{};
    for(int j=0;j<n;++j){
        std::array<int,4> js{};int k=0;
        for(int l=0;l<n;++l)if(l!=j)js[k++]=l;
        if(n==3) co[j]=a[0][js[0]]*a[1][js[1]]-a[0][js[1]]*a[1][js[0]];
        if(n==4) co[j]=d3(a[0][js[0]],a[0][js[1]],a[0][js[2]],a[1][js[0]],a[1][js[1]],a[1][js[2]],a[2][js[0]],a[2][js[1]],a[2][js[2]]);
        if(n==5) co[j]=d4(a[0],a[1],a[2],a[3],js);
        if((n-1+j)%2)co[j]=-co[j];
    }
    return co;
}
I det(const Rows& a){return dot(a[n-1],cofactor(a));}
// All extreme points of each individual row box, except the zero row.
void make_extreme(){
    extreme.clear();
    for(int m=1;m<(1<<n);++m){V v{};for(int j=0;j<n;++j)if(m>>j&1)v[j]=cap[j];extreme.push_back(v);}
    for(int j=0;j<n;++j)for(int m=0;m<(1<<j);++m){V v{};v[j]=-1;for(int l=0;l<j;++l)if(m>>l&1)v[l]=cap[l];extreme.push_back(v);}
}
// Exact maximum absolute dot product over the union of all row boxes.
I support(const V& co){
    I mx=0;
    for(int sign:{1,-1}){
        I prefix=0;
        for(int j=0;j<n;++j){I q=sign*co[j];mx=std::max(mx,prefix-q);prefix+=std::max(I(0),q*cap[j]);}
        mx=std::max(mx,prefix);
    }
    return mx;
}
I high_cofactors, high_bases, rhs_cases;
bool filter_mode;
void extreme_go(int i){
    if(int(basis.size())==n-1){
        V co=cofactor(basis); I m=support(co);best=std::max(best,m);
        if(filter_mode&&m>=157){++high_cofactors;for(const V& v:actual)if(std::abs(dot(v,co))>=157)keep.insert(v);}
        return;
    }
    for(;i<=int(extreme.size())-(n-1-int(basis.size()));++i){basis.push_back(extreme[i]);extreme_go(i+1);basis.pop_back();}
}
void generate_actual(int i,int target,V v,int count){
    if(i==n){if(count>=2)actual.push_back(v);return;}
    if(target>=0&&i>=target){v[i]=(i==target?-1:0);generate_actual(i+1,target,v,count);}
    else for(int x=0;x<=cap[i];++x){v[i]=x;generate_actual(i+1,target,v,count+x);}
}
void rhs_go(I D,V& t,int i){
    if(i==n){
        ++rhs_cases;
        V num{};
        for(int j=0;j<n;++j){Rows B=basis;for(int k=0;k<n;++k)B[k][j]=t[k];num[j]=det(B);if(D<0)num[j]=-num[j];}
        D=std::abs(D);
        for(int j=0;j<n;++j)if(num[j]<=0||num[j]>D||(j&&num[j]<num[j-1]))return;
        for(int k=0;k<n;++k)assert(dot(basis[k],num)==D*t[k]);
        // Any three of the five variables may be the effective ones.
        for(int j=0;j<n;++j)for(int k=j+1;k<n;++k)for(int l=k+1;l<n;++l){
            I S=num[j]+num[k]+num[l];
            assert(!(S<D&&2501*(D-S)<=16*D));
        }
        return;
    }
    bool neg=false;int count=0;
    for(int j=0;j<n;++j){neg|=basis[i][j]<0;count+=std::max(I(0),basis[i][j]);}
    if(neg){t[i]=0;rhs_go(D,t,i+1);}
    else{assert(count>=2);t[i]=1;rhs_go(D,t,i+1);if(count>=3){t[i]=2;rhs_go(D,t,i+1);}}
}
void actual_go(const Rows& rows,int i){
    if(int(basis.size())==n-1){
        V co=cofactor(basis);
        for(int j=i;j<int(rows.size());++j){I D=dot(rows[j],co);if(std::abs(D)<157)continue;++high_bases;assert(std::abs(D)<=168);basis.push_back(rows[j]);V t{};rhs_go(D,t,0);basis.pop_back();}
        return;
    }
    for(;i<=int(rows.size())-(n-int(basis.size()));++i){basis.push_back(rows[i]);actual_go(rows,i+1);basis.pop_back();}
}
const std::vector<std::vector<I>> expected={{28,36,45,48,50,60,63},{48,70,84,88,99,102},{80,120,135,156,168}};
int total_cap=9; I max_total;
int partition_index;
void partitions(std::vector<int>& v,int left,int lower){
    if(int(v.size())==n){
        if(left)return;
        std::vector<int> p=v;I mx=0;int orders=0;
        do{cap={};std::copy(p.begin(),p.end(),cap.begin());make_extreme();basis.clear();best=0;filter_mode=false;extreme_go(0);mx=std::max(mx,best);++orders;}while(std::next_permutation(p.begin(),p.end()));
        if(total_cap==9){assert(partition_index<int(expected[n-3].size()));assert(mx==expected[n-3][partition_index++]);}max_total=std::max(max_total,mx);
        std::cout<<"capacities";for(int x:v)std::cout<<" "<<x;std::cout<<" maximum="<<mx<<" orders="<<orders<<"\n";
        return;
    }
    for(int x=lower;x<=left/(n-int(v.size()));++x){v.push_back(x);partitions(v,left-x,x);v.pop_back();}
}
// Exact maximal binary determinants via exterior products of distinct rows.
// A k-row exterior product stores the k-minors indexed by column masks.
using W = std::array<I,64>;
int binary_n; I binary_best;
std::vector<std::vector<int>> masks;
void binary_go(int first,int k,const W& w){
    if(k==binary_n-1){
        I pos=0,neg=0;
        int all=(1<<binary_n)-1;
        for(int j=0;j<binary_n;++j){I x=w[all^(1<<j)];if((binary_n-1+j)%2)x=-x;pos+=std::max(I(0),x);neg+=std::max(I(0),-x);}
        binary_best=std::max(binary_best,std::max(pos,neg));return;
    }
    for(int r=first;r<(1<<binary_n);++r){
        W q{};
        for(int m:masks[k+1]){
            int index=0;
            for(int j=0;j<binary_n;++j)if(m>>j&1){if(r>>j&1){I x=w[m^(1<<j)];q[m]+=((k+index)%2?-x:x);}++index;}
        }
        binary_go(r+1,k+1,q);
    }
}
void binary_check(){
    const I expected_binary[]={1,1,1,2,3,5,9};
    for(binary_n=2;binary_n<=6;++binary_n){
        masks.assign(binary_n+1,{});for(int m=0;m<(1<<binary_n);++m){int k=0;for(int j=0;j<binary_n;++j)k+=(m>>j)&1;masks[k].push_back(m);}
        W w{};w[0]=1;binary_best=0;binary_go(1,0,w);assert(binary_best==expected_binary[binary_n]);
        std::cout<<"binary maxdet "<<binary_n<<" = "<<binary_best<<"\n";
    }
}
int main(){
    for(n=3;n<=5;++n){partition_index=0;max_total=0;std::vector<int> v;partitions(v,9,1);assert(partition_index==int(expected[n-3].size()));}
    for(int c:{10,11}){total_cap=c;for(n=3;n<=4;++n){std::vector<int> v;max_total=0;partitions(v,c,1);I bound=c==10?(n==3?84:153):(n==3?112:216);assert(max_total==bound);}}
    binary_check();
    n=5;std::vector<int> p={1,2,2,2,2};
    const I expected_bases[]={0,0,6,13,130};int order=0;
    do{
        cap={};std::copy(p.begin(),p.end(),cap.begin());make_extreme();basis.clear();actual.clear();keep.clear();best=high_cofactors=high_bases=rhs_cases=0;filter_mode=true;
        for(int target=-1;target<n;++target)generate_actual(0,target,V{},0);
        extreme_go(0);Rows rows(keep.begin(),keep.end());basis.clear();actual_go(rows,0);
        assert(high_bases==expected_bases[order++]);
        std::cout<<"exceptional order";for(int x:p)std::cout<<" "<<x;std::cout<<": actual="<<actual.size()<<" filtered="<<rows.size()<<" high_cofactors="<<high_cofactors<<" high_bases="<<high_bases<<" rhs_cases="<<rhs_cases<<"\n";
    }while(std::next_permutation(p.begin(),p.end()));
    std::cout<<"PASS: all Q15 capacity patterns with at most two balanced components excluded\n";
}
