#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using A4=array<int,4>;
int rk[512],ker[512],lker[512],inv[512],trans[512];
int app(int a,int v){int w=0;for(int i=0;i<3;i++)if(v>>i&1)w^=(a>>(3*i))&7;return w;}
int mul(int a,int b){int m=0;for(int i=0;i<3;i++)m|=app(a,(b>>(3*i))&7)<<(3*i);return m;}
int tr(int a){int b=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(a>>(3*i+j)&1)b|=1<<(3*j+i);return b;}
int dot(int a,int b){return __builtin_parity(a&b);}
int eval(int f,int x){int v=0;for(int i=0;i<4;i++)if(x>>i&1)v^=(f>>(3*i))&7;return v;}
array<int,16> words(A4 b){array<int,16> w{};for(int x=1;x<16;x++){int i=__builtin_ctz(x);w[x]=w[x^(1<<i)]^b[i];}return w;}
uint64_t key(A4 b){int j=0;for(int p=0;p<9;p++){int k=j;while(k<4&&!(b[k]>>p&1))k++;if(k==4)continue;swap(b[j],b[k]);for(int i=0;i<4;i++)if(i!=j&&(b[i]>>p&1))b[i]^=b[j];if(++j==4)break;}assert(j==4);uint64_t z=0;for(int i=0;i<4;i++)z|=uint64_t(b[i])<<(9*i);return z;}
A4 unkey(uint64_t z){A4 b{};for(int i=0;i<4;i++)b[i]=(z>>(9*i))&511;return b;}
bool good(A4 b){auto w=words(b);int k=0,l=0,n2=0;for(int x=1;x<16;x++){int a=w[x];if(rk[a]<2)return false;if(rk[a]==2){if((k&ker[a])||(l&lker[a]))return false;k|=ker[a];l|=lker[a];n2++;}}return n2==7&&k==254&&l==254;}
unordered_set<uint64_t> all;uint64_t total=0;
void bases(int i,A4 &b,A4 piv){if(i==4){total++;if(good(b))all.insert(key(b));return;}int p=piv[i],free=0;for(int q=p+1;q<9;q++){bool is=false;for(int j=0;j<4;j++)is|=q==piv[j];if(!is)free|=1<<q;}for(int s=free;;s=(s-1)&free){b[i]=(1<<p)|s;bases(i+1,b,piv);if(!s)break;}}
struct Counts{int rows=0,cols=0;uint64_t pairs=0;array<uint64_t,17> ncomp{};int rank3spaces=0;};
Counts lifts(A4 b){auto w=words(b);vector<int> I,S;for(int x=1;x<16;x++)(rk[w[x]]==3?I:S).push_back(x);assert(I.size()==8&&S.size()==7);vector<array<int,8>> rows,cols;for(int f=0;f<4096;f++){
 bool ok=true;for(int x:S){int k=__builtin_ctz(ker[w[x]]);if(!dot(eval(f,x),k)){ok=false;break;}}
 if(ok){int seen=0;array<int,8> r{};for(int i=0;i<8;i++){int x=I[i];r[i]=app(trans[inv[w[x]]],eval(f,x));seen|=1<<r[i];}if(seen==255)rows.push_back(r);}
 ok=true;for(int x:S){int l=__builtin_ctz(lker[w[x]]);if(!dot(eval(f,x),l)){ok=false;break;}}
 if(ok){int seen=0;array<int,8> c{};for(int i=0;i<8;i++){int x=I[i];c[i]=app(inv[w[x]],eval(f,x));seen|=1<<c[i];}if(seen==255)cols.push_back(c);}
 }
 Counts out;out.rows=rows.size();out.cols=cols.size();out.pairs=uint64_t(rows.size())*cols.size();
 array<int,256> pattern{};for(int a=0;a<16;a++){int z=0;for(int i=0;i<8;i++)z|=dot(a,I[i])<<i;pattern[z]++;}
 // Recover r(D) from the left-kernel coordinates r(D)D^{-1}.
 for(auto r:rows)for(auto c:cols){int z=0;for(int i=0;i<8;i++){int rr=app(trans[w[I[i]]],r[i]);z|=(1^dot(rr,c[i]))<<i;}out.ncomp[pattern[z]]++;}
 for(int a=1;a<16;a++){bool ok=true;for(int x=1;x<16;x++)if(!dot(a,x)&&rk[w[x]]!=3)ok=false;if(ok)out.rank3spaces++;}
 return out;
}
int main(){vector<int> gl;for(int a=0;a<512;a++){int k=0;for(int v=1;v<8;v++)if(!app(a,v))k|=1<<v;ker[a]=k;rk[a]=3-__builtin_ctz((unsigned)(__builtin_popcount((unsigned)k)+1));trans[a]=tr(a);if(rk[a]==3)gl.push_back(a);}for(int a=0;a<512;a++)lker[a]=ker[trans[a]];for(int a:gl){for(int b:gl)if(mul(a,b)==273){inv[a]=b;break;}assert(inv[a]);}assert(gl.size()==168);
 A4 b{};for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<9;k++)for(int l=k+1;l<9;l++)bases(0,b,{i,j,k,l});cout<<"all RREF four-spaces "<<total<<" admissible "<<all.size()<<"\n";
 vector<uint64_t> keys(all.begin(),all.end());sort(keys.begin(),keys.end());int classes=0;uint64_t labeled=0,possible=0,noncomp=0;while(!all.empty()){
  uint64_t z=*min_element(all.begin(),all.end());A4 bb=unkey(z);set<uint64_t> orbit;for(int l:gl)for(int r:gl){A4 cc{};for(int i=0;i<4;i++)cc[i]=mul(mul(l,bb[i]),r);orbit.insert(key(cc));}for(auto q:orbit)assert(all.erase(q)==1);labeled+=orbit.size();
  Counts c=lifts(bb);classes++;possible+=c.pairs;noncomp+=c.ncomp[0];cout<<"class "<<classes<<" basis";for(int x:bb)cout<<" "<<x;cout<<" orbit "<<orbit.size()<<" rows "<<c.rows<<" cols "<<c.cols<<" pairs "<<c.pairs<<" full3 "<<c.rank3spaces<<" complements";for(int i=0;i<=16;i++)if(c.ncomp[i])cout<<" "<<i<<":"<<c.ncomp[i];cout<<"\n";
 }
 cout<<"classes "<<classes<<" labeled "<<labeled<<" pairs over reps "<<possible<<" without full-rank complement "<<noncomp<<"\n";
}
