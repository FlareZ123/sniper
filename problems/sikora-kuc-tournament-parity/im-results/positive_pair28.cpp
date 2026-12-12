// Exact enumeration of a carousel plus two vertices. C++17, no floating point.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using U=uint32_t; using I=int64_t;
int bit(U a,int i){return (a>>i)&1?1:-1;}
int pop(U a){return __builtin_popcount(a);}
U full(int m){return (U(1)<<m)-1;}
U rot(U a,int m){return ((a<<1)|(a>>(m-1)))&full(m);}
bool canon(U a,int m){U b=a;for(int i=1;i<m;i++){b=rot(b,m);if(b<a)return false;}return true;}
// cyclic transitions at edges i -> i+1 mod m
U transitions(U a,int m){return (a^((a>>1)|((a&1)<<(m-1))))&full(m);}
// Construct b from its even-sized transition set, with b_0=0.
U fromtrans(U e,int m){assert(!(pop(e)&1));U b=e<<1;for(int i=1;i<m;i*=2)b^=b<<i;return b&full(m);}
int arc(int i,int j,int m,U a,U b,int t){
 if(i==j)return 0;if(i>j)return -arc(j,i,m,a,b,t);
 if(j<m)return ((i+j)&1)?-1:1;
 if(i<m)return -bit(j==m?a:b,i);
 return t;
}
struct Kernel {I q,p,K;std::vector<I> w;};
Kernel kernel(const std::vector<int>&a,const std::vector<int>&b,int t){
 int m=a.size();I p=0,q=0;for(int i=0;i<m;i++){p+=a[i];q-=b[i];}
 assert(p!=0&&q!=0);I A=0,B=0,C=0;std::vector<I> h;h.reserve(m);
 for(int i=0;i<m;i++){C+=a[i]*B-b[i]*A;I H=q*A+p*B;A+=a[i];B+=b[i];h.push_back(H+q*A+p*B);}
 for(I&v:h)v=C-t-v;return {q,p,C-t,std::move(h)};
}
// Full positivity test; the given normalization has p,q>0.
bool fullpos(U a,U b,int m,int t,int p,int q){
 I A=0,B=0,C=0,maxh=-1000000;for(int i=0;i<m;i++){
 int x=bit(a,i),y=bit(b,i);C+=x*B-y*A;I h=q*A+p*B;A+=x;B+=y;maxh=std::max(maxh,h+q*A+p*B);
 }return C-t>maxh;
}
// Delete old vertices i,j; switch the strictly intervening old vertices.
// Return a positive nonregular kernel in the ORIGINAL tournament, or empty.
std::vector<I> witness(U a,U b,int m,int t,int i,int j){
 std::vector<int> aa,bb,sg,idx;aa.reserve(m-2);bb.reserve(m-2);
 for(int k=0;k<m;k++)if(k!=i&&k!=j){int s=i<k&&k<j?-1:1;idx.push_back(k);sg.push_back(s);aa.push_back(s*bit(a,k));bb.push_back(s*bit(b,k));}
 auto z=kernel(aa,bb,t);if((z.p>0)!=(z.q>0))return {};
 I sign=z.p>0?1:-1;std::vector<I>w(m+2);w[m]=sign*z.q;w[m+1]=sign*z.p;
 for(int k=0;k<m-2;k++){w[idx[k]]=sign*sg[k]*z.w[k];if(w[idx[k]]<=0)return {};}
 // Independent literal row equation and regularity checks.
 bool nonreg=false;
 for(int k=0;k<m+2;k++)if(k!=i&&k!=j){I sum=0;int d=0;for(int l=0;l<m+2;l++)if(l!=i&&l!=j){int e=arc(k,l,m,a,b,t);sum+=e*w[l];d+=e;}if(sum)throw std::runtime_error("kernel formula failed");if(d)nonreg=true;}
 return nonreg?w:std::vector<I>{};
}
int main(int argc,char**argv){
 if(argc!=2)return 2;int m=std::stoi(argv[1]);if(m<5||m>25||m%2==0)return 2;
 uint64_t pairs=0,positive=0,adj=0,nonadj=0;std::vector<uint64_t> gaps(m/2+1);U f=full(m);bool example=false;
 for(U a=0;a<=f;a++){
 int p=2*pop(a)-m;if(p<3||!canon(a,m))continue;
 U eligible=f^transitions(a,m);
 for(U e=eligible;;e=(e-1)&eligible){
  if(!(pop(e)&1)){
   U b0=fromtrans(e,m);
   for(U b:{b0,f^b0}){
    int q=m-2*pop(b);if(q<3)continue;
    if((transitions(a,m)&transitions(b,m))||transitions(b,m)!=e)throw std::runtime_error("enumeration error");
    ++pairs;
    for(int t:{-1,1})if(fullpos(a,b,m,t,p,q)){
     ++positive;bool found=false;
     // Cyclic adjacent pairs first, then all nonadjacent pairs.
     for(int i=0;i<m&&!found;i++){int j=(i+1)%m;auto w=witness(a,b,m,t,std::min(i,j),std::max(i,j));if(!w.empty()){++adj;++gaps[1];found=true;}}
     if(!found){for(int g=2;g<=m/2&&!found;g++)for(int i=0;i<m&&!found;i++){int j=(i+g)%m;auto w=witness(a,b,m,t,std::min(i,j),std::max(i,j));if(!w.empty()){
       ++nonadj;++gaps[g];found=true;if(!example){example=true;std::cout<<"NONADJ "<<m<<" a="<<a<<" b="<<b<<" t="<<t<<" delete="<<std::min(i,j)<<","<<std::max(i,j)<<" weights=";for(I v:w)std::cout<<v<<",";std::cout<<"\n";}
     }}}
     if(!found){std::cout<<"FAIL m="<<m<<" a="<<a<<" b="<<b<<" t="<<t<<" p="<<p<<" q="<<q<<"\n";return 1;}
    }
   }
  }
  if(!e)break;
 }
 }
 std::cout<<"PASS m="<<m<<" canonical_no_simultaneous_transition_pairs="<<pairs<<" positive="<<positive<<" adjacent="<<adj<<" nonadjacent="<<nonadj<<" gaps=";for(size_t g=1;g<gaps.size();g++)if(gaps[g])std::cout<<g<<":"<<gaps[g]<<",";std::cout<<"\n";
}
