#define COSET_NO_MAIN
#include "coset5.cpp"
// Compare each signed-coset operator to the full group-algebra action,
// including nonconstant packed inputs and the two restricted right stars.
void test(vector<int> z,int s){Module m(z,s);int n=m.n,N=m.N,F=fact[n];vector<W>a(N),b(N),full(F);mt19937_64 g(0x43534554+s+n);for(auto&x:a)for(int k=0;k<L;k++)x|=(g()%5)<<(4*k);vector<int>idx(F),sg(F);for(int i=0;i<F;i++){auto w=decode(n,i);uint64_t key=0;int neg=0,st=0;for(int c=0;c<(int)z.size();c++){for(int j=st;j<st+z[c];j++){key|=uint64_t(c)<<(4*w[j]);if(s>>c&1)for(int k=st;k<j;k++)neg^=w[k]>w[j];}st+=z[c];}idx[i]=m.ids.at(key);sg[i]=neg;full[i]=neg?mul5(a[idx[i]],4):a[idx[i]];}
for(int j=2;j<=n;j++)for(bool rt:{false,true}){if(rt&&j<n-1)continue;m.mult(j,rt,a.data(),b.data());for(int i=0;i<F;i++){auto w=decode(n,i);W x=0;for(int k=0;k<j-1;k++){if(rt)swap(w[k],w[j-1]);else for(int &v:w){if(v==k)v=j-1;else if(v==j-1)v=k;}x=add5(x,full[encode(w)]);if(rt)swap(w[k],w[j-1]);else for(int &v:w){if(v==k)v=j-1;else if(v==j-1)v=k;}}assert(x==(sg[i]?mul5(b[idx[i]],4):b[idx[i]]));}}}
int main(){prepare();for(auto z:vector<vector<int>>{{1,1,1},{2,1,1},{3,1,1},{2,2,1,1},{4,1,1},{3,2,1,1},{2,2,1,1,1}}){for(int s=0;s<(1<<(int)z.size());s++){bool ok=true;for(int i=0;i<(int)z.size();i++)if(z[i]==1&&(s>>i&1))ok=false;if(ok)test(z,s);}}cout<<"SIGNED COSET literal comparison PASS"<<endl;}
