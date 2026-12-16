// Exact finite lower-cover certificate for weighted bipartite cactus reservoirs.
// g++ -O3 -std=c++20 weighted_cactus_agent27.cpp -o cactus && ./cactus
// Optional: ./cactus --verify reads cactus-cover-{0,1}.txt instead of discovery.
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <stdexcept>
#include <string>
using namespace std; using U=uint64_t;
void require(bool b){if(!b)throw runtime_error("certificate obligation failed");}
template<int N> struct Cover {
 array<vector<U>,N> b;
 bool covers(int k,U a)const{for(U x:b.at(k))if((x&a)==x)return true;return false;}
 bool put(int k,U a){if(covers(k,a))return false;auto &v=b.at(k);v.erase(remove_if(v.begin(),v.end(),[&](U x){return (a&x)==a;}),v.end());v.push_back(a);return true;}
 bool has(int k,U a)const{auto &v=b.at(k);return find(v.begin(),v.end(),a)!=v.end();}
 vector<pair<int,U>> all()const{vector<pair<int,U>> v;for(int k=0;k<N;k++)for(U a:b[k])v.emplace_back(k,a);return v;}
 int size()const{int n=0;for(auto &v:b)n+=v.size();return n;}
 void write(ostream& o)const{auto v=all();sort(v.begin(),v.end());o<<v.size()<<'\n';for(auto [k,a]:v)o<<k<<' '<<hex<<a<<dec<<'\n';}
 void read(istream& i){size_t n;require(bool(i>>n));for(size_t j=0;j<n;j++){int k;U a;require(bool(i>>k>>hex>>a>>dec));require(k>=0&&k<N);b[k].push_back(a);}}
};
// Aggregate/block keys: d mod EIGHT (not four), number of included vertices mod2,
// sum of included weights mod2. Types have only last two bits. Word keys additionally
// track length truncated at 3 and length parity independently.
int key(int d,int p,int w){return 4*d+2*p+w;}
int addkey(int a,int b){return 4*((a/4+b/4)%8)+((a^b)&3);}
int wordkey(int pw,int l,int o){return 4*(2*l+o)+pw;}
int extkey(int k,int j){return wordkey((k^j)&3,min(3,k/8+1),1-(k/4%2));}
int weight(int g,int d,int a){int z=(a+d/2+(g||d%2))%4;return ((z+4-((z-g+4)%2))%4)/2;}
int mask(U A,int a,int b){int m=0;for(int r=0;r<4;r++)if(A>>(4*r+(r-a-b+8)%4)&1)m|=1<<r;return m;}
U bridge(U A,int a){U t=0;for(int r=0;r<4;r++)for(int b=0;b<2;b++)if(mask(A,a,b)&(15^(1<<r)))t|=U(1)<<(4*r+b);return t;}
U mat(U A,int a){U M=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=r&&(mask(A,a,x+y)>>u&1))M|=U(1)<<(8*(4*x+r)+4*y+u);return M;}
U mul(U A,U B){U C=0;for(int i=0;i<8;i++){int row=(A>>(8*i))&255,rr=0;while(row){int j=__builtin_ctz(unsigned(row));row&=row-1;rr|=(B>>(8*j))&255;}C|=U(rr)<<(8*i);}return C;}
U block(U M){U A=0;for(int r=0;r<4;r++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)if((M>>(8*(4*x+r)+4*y))&(15^(1<<r)))A|=U(1)<<(4*r+x+y);return A;}
int conv[16][16]; U combine(U A,U B){U C=0;for(int r=0;r<4;r++)C|=U(conv[(A>>(4*r))&15][(B>>(4*r))&15])<<(4*r);return C;}
struct Certificate{Cover<32>A,B;Cover<4>T;Cover<32>W;};
void discover(int g,Certificate& c){auto &[A,B,T,W]=c;A.put(0,0x1111);for(int it=0;;it++){
 for(auto [k,a]:A.all())for(int off=0;off<4;off++){int d=k/4,p=(k/2)%2,w=k%2;
 if(p==1&&(w^weight(g,d,off))==1)require(mask(a,off,0)!=0);
 if(!p)B.put(key(1,1,w^weight(g,(d+1)%8,off)),bridge(a,off));
 T.put(2*(p^1)+(w^weight(g,(d+2)%8,off)),mat(a,off));}
 auto ts=T.all();for(auto [k,a]:ts)W.put(wordkey(k,1,1),a);
 auto q=W.all();for(size_t i=0;i<q.size();i++){auto [k,a]=q[i];if(!W.has(k,a))continue;
 if(k/8==3&&k/4%2==1)B.put(8+(k&3),block(a));
 for(auto [j,b]:ts){U d=mul(a,b);int kk=extkey(k,j);if(W.put(kk,d))q.emplace_back(kk,d);}}
 auto bs=B.all();q=A.all();int add=0;for(size_t i=0;i<q.size();i++){auto [k,a]=q[i];if(!A.has(k,a))continue;for(auto [j,b]:bs){int kk=addkey(k,j);U d=combine(a,b);if(A.put(kk,d)){q.emplace_back(kk,d);add++;}}}
 cout<<"g="<<g<<" round="<<it<<" A="<<A.size()<<" B="<<B.size()<<" T="<<T.size()<<" W="<<W.size()<<endl;
 if(!add)return;
 }}
// Separate literal replay. Uses explicit loops over actual residues, over the middle
// state of a relation product, and checks the weight via its defining two intervals.
int wref(int g,int d,int a){int out=-1;for(int D=g;D<4;D+=2)for(int e=0;e<2;e++)if((D+8-d/2-(g==1||d%2==1)+e)%4==a){require(out==-1);out=D/2;}require(out>=0);return out;}
bool allowed(U A,int a,int b,int r){for(int s=0;s<4;s++)if((A>>(4*r+s)&1)&&((a+b+s)%4==r))return true;return false;}
U combine_ref(U a,U b){U out=0;for(int r=0;r<4;r++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)if((a>>(4*r+i)&1)&&(b>>(4*r+j)&1))out|=U(1)<<(4*r+(i+j)%4);return out;}
U mul_ref(U a,U b){U out=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(a>>(8*i+j)&1)for(int k=0;k<8;k++)if(b>>(8*j+k)&1)out|=U(1)<<(8*i+k);return out;}
void verify(int g,const Certificate& c){auto &[A,B,T,W]=c;uint64_t roots=0,brs=0,types=0,seeds=0,cycs=0,words=0,joins=0;
 require(A.covers(0,0x1111));
 // All abstract relations must have the advertised width; metadata keys are bounded.
 for(auto [k,a]:A.all()){require(a<=0xffff);int d=k/4,p=k/2%2,w=k%2;
 for(int off=0;off<4;off++){require(weight(g,d,off)==wref(g,d,off));
 if(p==1&&(w^wref(g,d,off))==1){bool ok=false;for(int r=0;r<4;r++)ok|=allowed(a,off,0,r);require(ok);roots++;}
 if(!p){U b=0;for(int r=0;r<4;r++)for(int x=0;x<2;x++)for(int u=0;u<4;u++)if(u!=r&&allowed(a,off,x,u))b|=U(1)<<(4*r+x);require(B.covers(4+2+(w^wref(g,(d+1)%8,off)),b));brs++;}
 U t=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=r&&allowed(a,off,x+y,u))t|=U(1)<<(8*(4*x+r)+4*y+u);require(T.covers(2*(p^1)+(w^wref(g,(d+2)%8,off)),t));types++;
 }}
 for(auto [k,b]:B.all()){require(b<=0xffff&&(k/4==1||k/4==2));if(k/4==1)require(k/2%2==1);}
 auto ts=T.all();for(auto [k,t]:ts){require(W.covers(12+k,t));seeds++;}
 for(auto [k,m]:W.all()){int p=k/2%2,w=k%2,len=k/8,odd=k/4%2;require(len>=1&&len<=3&&(len==3||odd==len%2));
 if(len==3&&odd==1){U b=0;for(int r=0;r<4;r++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=r&&(m>>(8*(4*x+r)+4*y+u)&1))b|=U(1)<<(4*r+x+y);require(B.covers(8+2*p+w,b));cycs++;}
 for(auto [j,t]:ts){int kk=8*min(3,len+1)+4*(1-odd)+2*(p^(j/2%2))+(w^(j%2));require(W.covers(kk,mul_ref(m,t)));words++;}}
 auto bs=B.all();for(auto [k,a]:A.all())for(auto [j,b]:bs){int kk=4*((k/4+j/4)%8)+2*((k/2%2)^(j/2%2))+((k%2)^(j%2));require(A.covers(kk,combine_ref(a,b)));joins++;}
 cout<<"REPLAY PASS g="<<g<<" roots="<<roots<<" bridges="<<brs<<" types="<<types<<" seeds="<<seeds<<" cycle extraction="<<cycs<<" products="<<words<<" joins="<<joins<<endl;
}
int main(int argc,char**argv){for(int a=0;a<16;a++)for(int b=0;b<16;b++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)if((a>>i&1)&&(b>>j&1))conv[a][b]|=1<<((i+j)%4);for(int g=0;g<2;g++){Certificate c;string file="cactus-cover-"+to_string(g)+".txt";if(argc==2&&string(argv[1])=="--verify"){ifstream i(file);c.A.read(i);c.B.read(i);c.T.read(i);c.W.read(i);string rest;require(!(i>>rest));}else{discover(g,c);ofstream o(file);c.A.write(o);c.B.write(o);c.T.write(o);c.W.write(o);}verify(g,c);}cout<<"WEIGHTED CACTUS CERTIFICATE PASS"<<endl;}
