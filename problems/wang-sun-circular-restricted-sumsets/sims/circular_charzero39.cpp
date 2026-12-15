// Exact order-pattern enumeration for |A|=2, |B|=3, |C|=3, |D|=4.
// Assuming <=4 cyclic sums, every opposite pair (x,z) deletes at least
// two elements from B,D combined. The analytic argument excludes
// x or z outside B union D. Thus enumerate all order patterns in B union D.
// Each proper tuple sum has a cumulative-count vector. A strict chain
// under coordinatewise domination gives distinct ordered sums for all
// real spacings of the union, with no numerical sampling.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;

using V=array<int,6>;
int pc(int m){return __builtin_popcount((unsigned)m);}
vector<int> elems(int m,int k){vector<int> r;for(int i=0;i<k;i++)if(m&(1<<i))r.push_back(i);return r;}
bool le(const V&a,const V&b){for(int i=0;i<6;i++)if(a[i]>b[i])return false;return true;}
int longest(const set<V>& forms) {
    vector<V> f(forms.begin(),forms.end()); // lex order extends strict dominance
    vector<int> dp(f.size(),1);
    int best=0;
    for(size_t j=0;j<f.size();j++){
        for(size_t i=0;i<j;i++)if(le(f[i],f[j]))dp[j]=max(dp[j],dp[i]+1);
        best=max(best,dp[j]);
    }
    return best;
}
void printmask(int m,int k){for(int i=0;i<k;i++)if(m&(1<<i))cout<<i;}
int main(){
    long long unions=0,patterns=0,admissible=0,residual=0;
    array<long long,30> hist{};
    for(int k=4;k<=7;k++){
        int all=(1<<k)-1;
        for(int b=1;b<=all;b++)if(pc(b)==3)
        for(int d=1;d<=all;d++)if(pc(d)==4&&(b|d)==all){
            unions++;
            auto B=elems(b,k),D=elems(d,k);
            for(int a=1;a<=all;a++)if(pc(a)==2)
            for(int c=1;c<=all;c++)if(pc(c)==3){
                patterns++;
                auto A=elems(a,k),C=elems(c,k);
                bool ok=true;
                for(int x:A)for(int z:C){
                    int q=(1<<x)|(1<<z);
                    if(pc(b&q)+pc(d&q)<2)ok=false;
                }
                if(!ok)continue;
                admissible++;
                set<V> forms;
                for(int x:A)for(int y:B)for(int z:C)for(int w:D){
                    if(x==y||y==z||z==w||w==x)continue;
                    V f{};
                    for(int i=0;i<k-1;i++)f[i]=(x>i)+(y>i)+(z>i)+(w>i);
                    forms.insert(f);
                }
                int L=longest(forms);
                hist[L]++;
                if(L<5){
                    residual++;
                    if(residual<=100){
                        cout<<"RESIDUAL k="<<k<<" A=";printmask(a,k);
                        cout<<" B=";printmask(b,k);cout<<" C=";printmask(c,k);
                        cout<<" D=";printmask(d,k);cout<<" chain="<<L<<" forms=";
                        for(auto f:forms){cout<<"[";for(int i=0;i<k-1;i++)cout<<f[i];cout<<"]";}
                        cout<<"\n";
                    }
                }
            }
        }
    }
    cout<<"UNIONS "<<unions<<" PATTERNS "<<patterns<<" ADMISSIBLE "<<admissible
        <<" RESIDUAL "<<residual<<"\nHIST";
    for(size_t i=0;i<hist.size();i++)if(hist[i])cout<<" "<<i<<":"<<hist[i];
    cout<<"\n";
}
