// Numerical diagnostic of the compact r=2 recurrence. Build: c++ -O3 -std=c++17 dp_normalized_agent12.cpp -o dp
// Run: ./dp 500. Floating-point counts, not a proof premise.
// Prints n, b_n=tau^n c_n/n!, log b_n, n log(b_n/b_(n-1)).
#include <vector>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
using namespace std;
using V=vector<double>;
struct Layer {
    int n,U; vector<V> a;
    Layer(int n):n(n),U(n/2+3),a((n+1)*U) {
        for(int s=n%2;s<=n;s+=2)
            for(int u=0;u<=(n-s)/2+1;u++)
                if(s+u) a[s*U+u].resize(s+u);
    }
    V *get(int s,int u) {
        if(s<0||s>n||u<0||u>=U)return nullptr;
        auto &v=a[s*U+u]; return v.empty()?nullptr:&v;
    }
};
int main(int argc,char **argv) {
    int maxn=argc>1?atoi(argv[1]):100;
    const double tau=3*acos(-1.)*acos(-1.)/8;
    Layer cur(1); (*cur.get(1,1))[1]=tau; double last=tau;
    for(int n=1;n<=maxn;n++) {
        double tot=0; for(auto &a:cur.a)for(double v:a)tot+=v;
        if(n<=15||n%10==0) {
            printf("%d %.16g %.12g %.12g\n",n,tot,log(tot),n==1?0:n*log(tot/last));
            fflush(stdout);
        }
        if(n==maxn)break;
        Layer nxt(n+1); double factor=tau/(n+1);
        for(int s=n%2;s<=n;s+=2)for(int u=0;u<=(n-s)/2+1;u++) {
            V *ap=cur.get(s,u); if(!ap)continue; auto &a=*ap; int N=s+u;
            V *ra=nxt.get(s-1,u+1),*rn=nxt.get(s-1,u),*fa=nxt.get(s+1,u),*fn=nxt.get(s+1,u-1);
            // Ascending choice i: sum over old cutoffs h<=i.
            double p=0;
            for(int i=0;i<N;i++) {
                p+=factor*a[i];
                if(i<s){if(ra)(*ra)[i]+=p;}else {if(fa)(*fa)[i+1]+=p;}
            }
            // Nonascending choice i: sum over old cutoffs h>i.
            p=0;
            for(int i=N-2;i>=0;i--) {
                p+=factor*a[i+1];
                if(i<s){if(rn)(*rn)[i]+=p;}else{if(fn)(*fn)[i+1]+=p;}
            }
        }
        last=tot;cur=move(nxt);
    }
}
