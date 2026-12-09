#include <bits/stdc++.h>
using namespace std;
using ll=long long;
struct Result {ll e; vector<ll> rank;};
Result calc(const vector<int>&pre,int mask){
    int n=pre.size(),M=1<<n; vector<ll> f(M),b(M); f[0]=1;
    for(int s=0;s<M;s++) if(!(s&~mask)&&f[s]){
        for(int j=0;j<n;j++)if((mask>>j&1)&&!(s>>j&1)&&!(pre[j]&mask&~s))f[s|1<<j]+=f[s];
    }
    b[mask]=1; vector<ll> rank(n);
    for(int s=mask;;s=(s-1)&mask){
        if(f[s])for(int j=0;j<n;j++)if((mask>>j&1)&&!(s>>j&1)&&!(pre[j]&mask&~s)){
            int ss=s|1<<j; b[s]+=b[ss]; rank[j]+=f[s]*b[ss]*(__builtin_popcount((unsigned)s)+1);
        }
        if(!s)break;
    }
    return {f[mask],rank};
}
int n; vector<int> pre; ll cnt=0, tests=0; double best=0,bestnorm=0;
void go(int i){
    if(i==n){
        cnt++; int all=(1<<n)-1; auto P=calc(pre,all);
        for(int x=0;x<n;x++){
            auto Q=calc(pre,all^(1<<x)); double R=(double)P.e/Q.e;
            for(int y=0;y<n;y++)if(y!=x){
                tests++; ll v=P.rank[y]*Q.e-Q.rank[y]*P.e;
                assert(v<=P.e*P.e&&v>=P.e*Q.e-P.e*P.e);
                double d=(double)v/(P.e*Q.e);
                double hn=(double)P.rank[y]/P.e/(n+1)-(double)Q.rank[y]/Q.e/n;
                if(R>1.00001){best=max(best,max(d-1,-d)/(R-1));bestnorm=max(bestnorm,abs(hn)*n/R);}
            }
        }
        return;
    }
    for(int p=0;p<1<<i;p++){
        bool ok=1;
        for(int j=0;j<i;j++)if((p>>j&1)&&(pre[j]&~p)){ok=0;break;}
        if(ok){pre[i]=p;go(i+1);}
    }
}
int main(int argc,char**argv){
    int limit=argc>1?atoi(argv[1]):7; assert(limit>=2&&limit<=7);
    for(n=2;n<=limit;n++){
        pre.assign(n,0);go(0);
        cout<<"n "<<n<<" cumulative posets "<<cnt<<" tests "<<tests<<" observed raw slope "<<best<<" normalized ratio "<<bestnorm<<endl;
    }
    if(limit==7)assert(cnt==101658&&tests==4202362);
}
