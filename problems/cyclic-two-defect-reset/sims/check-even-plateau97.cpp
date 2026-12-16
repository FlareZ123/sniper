// Independent literal inverse-image closure diagnostic, not used as a proof
// of the unbounded theorem. Build: g++ -std=c++17 -O3 check-even-plateau97.cpp -o check-even
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Edge=pair<int,int>;

// All seeds and all rotations. Monotonicity in the moving frame means
// that n idle phases certify non-synchronization.
int threshold(int n,const vector<Edge>& E){
    Mask full=(Mask(1)<<n)-1;
    int best=n*n+1;
    for(int s=0;s<n;s++){
        Mask S=Mask(1)<<s; int idle=0;
        for(int R=0;R<best;R++){
            Mask before=S,old;
            do{old=S;for(auto[p,q]:E)if((S>>q)&1) S|=Mask(1)<<p;}while(S!=old);
            if(S==full){best=R;break;}
            if(S==before){if(++idle>=n)break;}else idle=0;
            S=(S>>1)|((S&1)<<(n-1));
        }
    }
    return best>n*n?-1:best+n-1;
}
int step(int n,Edge x){return (x.second-x.first+n)%n;}
int plateau(int n){int k=n/2;return 2*k*k-2*k+1;}
int start(int n){int k=n/2;return k-(k%2);}
bool extremal(int n,const vector<Edge>& E){
    int p=-1,k=n/2;
    for(auto z:E){int d=step(n,z);if(d==1){if(p>=0)return false;p=z.first;}else if(d!=k)return false;}
    if(p<0)return false;
    for(auto z:E)if(step(n,z)==k && (p-z.first+n)%n>=k)return false;
    return E.size()>=2;
}
void check(int n,const vector<Edge>& E,uint64_t &cases,uint64_t &eq,uint64_t &sync){
    int t=threshold(n,E),g=n;
    for(auto x:E)g=gcd(g,step(n,x));
    assert((t>=0)==(g==1)); ++cases;
    if(t<0)return;
    ++sync;
    if(t>plateau(n)||(t==plateau(n))!=extremal(n,E)){
        cerr<<"FAIL n="<<n<<" m="<<E.size()<<" t="<<t<<" E=";for(auto[p,q]:E)cerr<<p<<":"<<q<<" ";cerr<<endl;abort();
    }
    if(t==plateau(n))++eq;
}
void full(int n,int m){
    vector<Edge> all,E;for(int p=0;p<n;p++)for(int q=0;q<n;q++)if(p!=q)all.push_back({p,q});
    uint64_t cases=0,eq=0,sync=0;
    auto dfs=[&](auto&&self,int s,int l)->void{if(!l){check(n,E,cases,eq,sync);return;}for(int p=s;p<=int(all.size())-l;p++){E.push_back(all[p]);self(self,p+1,l-1);E.pop_back();}};
    dfs(dfs,0,m);
    cout<<"full n="<<n<<" m="<<m<<" cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
void rare(int n,int m){
    // Rotationally normalize the rare source to zero.
    uint64_t cases=0,eq=0,sync=0;
    for(int d=1;d<n;d++)for(int e=1;e<n;e++)if(d!=e){
        vector<Edge>E{{0,d}};
        auto dfs=[&](auto&&self,int s,int l)->void{if(!l){check(n,E,cases,eq,sync);return;}for(int p=s;p<=n-l;p++){E.push_back({p,(p+e)%n});self(self,p+1,l-1);E.pop_back();}};
        dfs(dfs,0,m-1);
    }
    cout<<"rare n="<<n<<" m="<<m<<" cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
void twoStep(int n,int m){
    uint64_t cases=0,eq=0,sync=0;
    for(int d=1;d<n;d++)for(int e=d+1;e<n;e++){
        vector<Edge>E,all;
        for(int p=0;p<n;p++)all.push_back({p,(p+d)%n});
        for(int p=0;p<n;p++)all.push_back({p,(p+e)%n});
        auto dfs=[&](auto&&self,int s,int l)->void{if(!l){if(step(n,E.front())!=step(n,E.back()))check(n,E,cases,eq,sync);return;}for(int p=s;p<=int(all.size())-l;p++){E.push_back(all[p]);self(self,p+1,l-1);E.pop_back();}};
        dfs(dfs,0,m);
    }
    cout<<"two-step n="<<n<<" m="<<m<<" cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
void randomChecks(){
    mt19937 rng(9703);uint64_t cases=0,eq=0,sync=0;
    for(int n=8;n<=44;n+=2){
        vector<Edge>all;for(int p=0;p<n;p++)for(int q=0;q<n;q++)if(p!=q)all.push_back({p,q});
        int k=n/2;
        for(int m=start(n);m<=k+3;m++)for(int i=0;i<200;i++){
            vector<Edge>E;
            if(i%3==0){shuffle(all.begin(),all.end(),rng);E.assign(all.begin(),all.begin()+m);}
            else {
                int d=1+rng()%(n-1),e=1+rng()%(n-2);if(e>=d)++e;
                int a=1+rng()%(m-1);
                vector<int>P(n);iota(P.begin(),P.end(),0);
                shuffle(P.begin(),P.end(),rng);for(int j=0;j<a;j++)E.push_back({P[j],(P[j]+d)%n});
                shuffle(P.begin(),P.end(),rng);for(int j=0;j<m-a;j++)E.push_back({P[j],(P[j]+e)%n});
            }
            check(n,E,cases,eq,sync);
        }
        // Every selected half-turn source set lies in the prescribed half-circle.
        for(int p=0;p<n;p++)for(int h=start(n)-1;h<=k;h++){
            vector<int> H;for(int j=0;j<k;j++)H.push_back((p-j+n)%n);
            shuffle(H.begin(),H.end(),rng);vector<Edge>E{{p,(p+1)%n}};
            for(int j=0;j<h;j++)E.push_back({H[j],(H[j]+k)%n});
            check(n,E,cases,eq,sync);
        }
    }
    cout<<"random + witness n<=44 cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
int main(int argc,char**argv){
    int mode=argc>1?atoi(argv[1]):0;
    if(mode==0||mode==1){full(8,4);full(8,5);}
    if(mode==0||mode==2){for(int n=8;n<=14;n+=2)for(int m=start(n);m<=n/2+2;m++)rare(n,m);}
    if(mode==0||mode==3){for(int m=4;m<=6;m++)twoStep(10,m);}
    if(mode==0||mode==4)randomChecks();
}
