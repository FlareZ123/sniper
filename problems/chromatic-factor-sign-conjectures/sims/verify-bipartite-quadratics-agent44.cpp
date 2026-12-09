// Exhaustive certificate: exclude q^2-4q+5 below order 7 and
// q^2-5q+7 below order 12 in finite simple bipartite graphs.
// A leaf adds q-1; isolated vertices add q. Remove these first.
// Enumerate multisets of nonempty neighborhoods of size >=2 on
// the smaller side, without quotienting by row symmetry.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
const I M=1000000009;
int m, maxn, minn, B;
I q;
vector<vector<int>> partitions;
vector<int> masks;
vector<vector<I>> fac, val;
vector<I> checked;
void part(int i,int k,vector<int>&p){
    if(i==m){partitions.push_back(p);return;}
    for(int j=0;j<=k;j++){p[i]=j;part(i+1,max(k,j+1),p);}
}
void walk(int depth,int start){
    if(depth>=minn){
        I sum=0;for(I x:val[depth])sum=(sum+x)%M;
        assert(sum!=0); ++checked[depth];
    }
    if(depth==maxn)return;
    for(int j=start;j<(int)masks.size();j++){
        for(int i=0;i<B;i++)val[depth+1][i]=val[depth][i]*fac[j][i]%M;
        walk(depth+1,j);
    }
}
I choose(int a,int b){I c=1;for(int j=1;j<=b;j++)c=c*(a-j+1)/j;return c;}
void exclude(I root,int trace,int norm,int minorder){
    q=root;assert(((q*q%M-trace*q+norm)%M+M)%M==0);
    I total=0;
    for(m=2;m<= (minorder-1)/2;m++){
        minn=m;maxn=minorder-1-m;
        partitions.clear();masks.clear();vector<int>p(m);
        part(1,1,p);B=partitions.size();
        for(int x=1;x<(1<<m);x++)if(__builtin_popcount((unsigned)x)>=2)masks.push_back(x);
        fac.assign(masks.size(),vector<I>(B));val.assign(maxn+1,vector<I>(B));checked.assign(maxn+1,0);
        for(int i=0;i<B;i++){
            auto &p=partitions[i];int k=0;
            for(int j:p)k=max(k,j+1);
            I a=1;for(int j=0;j<k;j++)a=a*(q-j)%M;
            val[0][i]=a;
            for(int j=0;j<(int)masks.size();j++){
                int b=0;for(int s=0;s<m;s++)if((masks[j]>>s)&1)b|=1<<p[s];
                fac[j][i]=q-__builtin_popcount((unsigned)b);
            }
        }
        walk(0,0);
        for(int n=minn;n<=maxn;n++){
            I expected=choose((int)masks.size()+n-1,n);
            assert(checked[n]==expected);total+=checked[n];
            cout<<trace<<" "<<m<<" "<<n<<" "<<checked[n]<<" PASS\n";
        }
    }
    cout<<"TOTAL trace="<<trace<<" cases="<<total<<" PASS\n";
}
int main(){exclude(430477713,4,5,7);exclude(115381401,5,7,12);}
