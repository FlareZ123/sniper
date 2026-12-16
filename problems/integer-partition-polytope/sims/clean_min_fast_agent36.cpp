#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int MAXN=8192, MAXK=12;
int k, doubled, lim, best, w[MAXK], m[MAXK], minw[MAXK], lo_first, hi_first;
uint64_t nodes[MAXK+1], leaves=0, prefix_reject=0, fibers=0, full_reject=0, positives=0, one_neg_reject=0, incompatible_reject=0;
using Vec=array<int,MAXK>;
unsigned char dp[MAXK+1][MAXN];
// Prior rows count unbounded solutions, capped at k+2. They are used
// only to test reachability or compare a sum against a cap <= k+2.
void collect(int n,int rem,Vec& cur,vector<Vec>& out){
    if(!n){assert(rem==0);out.push_back(cur);return;}
    for(int t=0;t*w[n-1]<=rem;t++)if(dp[n-1][rem-t*w[n-1]]){
        cur[n-1]=t;collect(n-1,rem-t*w[n-1],cur,out);
    }
}
int count_with_new(int n,int total,int cap){
    int c=0;for(int t=0;t*w[n-1]<=total;t++){
        c+=dp[n-1][total-t*w[n-1]];if(c>=cap)return cap;
    }return c;
}
vector<Vec> differences(int n,int total){
    Vec tmp{};vector<Vec> v;collect(n,total,tmp,v);
    vector<Vec> alt;bool center=false;
    for(auto y:v){bool is=true;for(int i=0;i<n;i++){y[i]-=m[i];if(y[i])is=false;}if(is)center=true;else alt.push_back(y);}
    assert(center);return alt;
}
// All alternatives in a clean fiber must have >=2 negative coordinates,
// and no pair (including repetition) has a feasible sum. Both properties
// are inherited by the directions supported in any partial coordinate set.
bool compatible(int n,const vector<Vec>& alt){
    for(auto &a:alt){int neg=0;for(int j=0;j<n;j++)neg+=a[j]<0;if(neg<2){++one_neg_reject;return false;}}
    for(int i=0;i<int(alt.size());i++)for(int l=0;l<=i;l++){
        bool bad=false;for(int j=0;j<n;j++)if(m[j]+alt[i][j]+alt[l][j]<0){bad=true;break;}
        if(!bad){++incompatible_reject;return false;}
    }return true;
}
__int128 det(vector<vector<__int128>> a){
    int n=a.size(); __int128 prev=1;int sgn=1;
    for(int j=0;j<n-1;j++){
        int p=j;while(p<n&&a[p][j]==0)++p;if(p==n)return 0;
        if(p!=j){swap(a[p],a[j]);sgn=-sgn;}
        auto pivot=a[j][j];
        for(int i=j+1;i<n;i++)for(int l=j+1;l<n;l++){
            auto num=a[i][l]*pivot-a[i][j]*a[j][l];assert(num%prev==0);a[i][l]=num/prev;
        }
        for(int i=j+1;i<n;i++)a[i][j]=0;
        prev=pivot;
    }
    return sgn*a[n-1][n-1];
}
bool positive_relation(const vector<Vec>& alt){
    assert(int(alt.size())==k);
    int sgn=0;
    for(int j=0;j<k;j++){
        vector<vector<__int128>> a(k-1,vector<__int128>(k-1));
        for(int i=0;i<k-1;i++){int p=0;for(int l=0;l<k;l++)if(l!=j)a[i][p++]=alt[l][i];}
        auto v=det(a)*(j%2?-1:1);int z=(v>0)-(v<0);if(!z||sgn*z<0)return false;sgn=z;
    }
    return true;
}
void dfs(int n,int sum,const bitset<MAXN>& box){
    ++nodes[n];
    int first=max(minw[n], n?w[n-1]+1:lo_first);
    for(int x=first;;x++){
        if(!n&&x>hi_first)break;
        int bound=sum+m[n]*x, p=x;
        for(int j=n+1;j<k;j++){p=max(p+1,minw[j]);bound+=m[j]*p;}
        if(bound>best)break;
        if(dp[n][x]||(m[n]==2&&2*x<=lim&&dp[n][2*x])){++one_neg_reject;continue;}
        w[n]=x;auto b=box;bool valid=true;
        for(int t=1;t<=m[n];t++){auto shift=box<<(t*x);if((b&shift).any()){valid=false;break;}b|=shift;}
        if(!valid)continue;
        int total=sum+m[n]*x;
        int count=count_with_new(n+1,total,k+2);
        if(n+1<k){
            if(count>n+1){++prefix_reject;continue;}
            if(count>1&&!compatible(n+1,differences(n+1,total)))continue;
            // Prepare next exact capped DP row (ascending unbounded recurrence).
            for(int t=0;t<=best;t++)dp[n+1][t]=min(k+2,int(dp[n][t])+(t>=x?dp[n+1][t-x]:0));
            dfs(n+1,total,b);
        }else{
            ++leaves;int g=0;for(int i=0;i<k;i++)g=gcd(g,w[i]);if(g!=1)continue;
            if(count!=k+1){++full_reject;continue;}
            ++fibers;auto alt=differences(k,total);
            if(!compatible(k,alt)||!positive_relation(alt))continue;
            ++positives;
            if(total<best){best=total;cerr<<"NEW "<<k<<" double="<<doubled<<" N="<<total<<" w=";for(int i=0;i<k;i++)cerr<<w[i]<<"x"<<m[i]<<",";cerr<<"\n";}
            if(total==best){cout<<"WITNESS "<<k<<" double="<<doubled<<" N="<<total<<" w=";for(int i=0;i<k;i++)cout<<w[i]<<"x"<<m[i]<<",";cout<<"\n";}
        }
    }
}
int main(int argc,char**argv){
    assert(argc==4||argc==6);k=atoi(argv[1]);doubled=atoi(argv[2]);lim=atoi(argv[3]);best=lim;
    lo_first=argc==6?atoi(argv[4]):1;hi_first=argc==6?atoi(argv[5]):lim;
    assert(k>=3&&k<MAXK&&lim<MAXN&&doubled<k);
    for(int i=0;i<k;i++)m[i]=1+(i==doubled);
    int P=1;for(int i=0;i<k;i++)P*=m[i]+1;
    for(int i=0;i<k;i++)minw[i]=(P/(m[i]+1)+1)/2;
    bitset<MAXN> b;b.set(0);dp[0][0]=1;dfs(0,0,b);
    cout<<"DONE k="<<k<<" double="<<doubled<<" limit="<<lim<<" first="<<lo_first<<".."<<hi_first<<" best="<<best<<" positives="<<positives<<" nodes=";
    for(int i=0;i<k;i++)cout<<nodes[i]<<",";
    cout<<" leaves="<<leaves<<" prefix_reject="<<prefix_reject<<" one_neg_reject="<<one_neg_reject<<" incompatible_reject="<<incompatible_reject<<" fibers="<<fibers<<" full_reject="<<full_reject<<"\n";
}
