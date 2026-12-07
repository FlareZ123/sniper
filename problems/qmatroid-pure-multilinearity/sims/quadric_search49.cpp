#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u16=uint16_t;
using u64=uint64_t;
int M[16][16],pw[16][16],allowed[16][16];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&16)a^=19;}return c;}
u16 pack(int a,int b,int c,int d){return a|b<<4|c<<8|d<<12;}
array<u16,4> moves(u16 w){int a=w&15,b=(w>>4)&15,c=(w>>8)&15,d=w>>12;return {pack(d,c,b,a),pack(M[a][pw[2][5]],M[b][pw[2][4]],M[c][2],d),pack(a,a^b,a^c,a^b^c^d),pack(M[a][2],M[b][2],M[c][2],M[d][2])};}
array<array<uint8_t,17>,65536> vals;
using Bits=array<u64,1024>;
Bits eqs[17][16];
struct Counters{uint64_t pairs=0,triples=0,full3=0,quads=0,full4=0;};
// Compute mask of allowed next values from the current image subspace (bitmask in K).
int extensionMask(int image){int n=__builtin_popcount((unsigned)image);if(n==1)return 65535;if(n==4)return image;int x=__builtin_ctz((unsigned)(image&~1));return allowed[x][0];}
// image list after adding one basis vector, independent of global span.
array<int,17> extend(const array<int,17>& images,int w){array<int,17> r{};for(int j=0;j<17;j++){r[j]=images[j];int v=vals[w][j];for(int x=0;x<16;x++)if(images[j]>>x&1)r[j]|=1<<(x^v);}return r;}
Bits candidates(const array<int,17>& image){Bits r;r.fill(~u64(0));for(int j=0;j<17;j++){int mask=extensionMask(image[j]);if(mask==65535)continue;Bits b{};for(int v=0;v<16;v++)if(mask>>v&1)for(int k=0;k<1024;k++)b[k]|=eqs[j][v][k];for(int k=0;k<1024;k++)r[k]&=b[k];}return r;}
vector<int> span(const vector<int>& basis){vector<int> r{0};for(int w:basis){int n=r.size();for(int i=0;i<n;i++)r.push_back(r[i]^w);}return r;}
bool complete(const array<int,17>& im){for(int x:im)if(__builtin_popcount((unsigned)x)!=4)return false;return true;}
bool minCoset(int x,const vector<int>& sp){for(int y:sp)if((x^y)<x||x==y)return false;return true;}
void dfs(vector<int>& basis,const array<int,17>& image,Counters& cnt){int k=basis.size();if(k==2)cnt.pairs++;if(k==3){cnt.triples++;if(complete(image)){cnt.full3++;if(cnt.full3<=5){cout<<"full3:";for(int a:basis)cout<<" "<<a;cout<<"\n";}}}if(k==4){cnt.quads++;if(complete(image)){cnt.full4++;if(cnt.full4<=5){cout<<"full4:";for(int a:basis)cout<<" "<<a;cout<<"\n";}}return;}
// If rank is below 2 at some point and only zero dimensions remain, no full solution.
Bits cand=candidates(image);vector<int> sp=span(basis);int lower=k==1?1:basis.back()+1;
for(int i=lower/64;i<1024;i++){u64 word=cand[i];if(i==lower/64)word&=(~u64(0))<<(lower%64);while(word){int bit=__builtin_ctzll(word);word&=word-1;int w=64*i+bit;if(!minCoset(w,sp))continue;auto newim=extend(image,w);basis.push_back(w);dfs(basis,newim,cnt);basis.pop_back();}}
}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=0;a<16;a++){pw[a][0]=1;for(int e=1;e<16;e++)pw[a][e]=M[pw[a][e-1]][a];}
// H=span(1,2), scalar multiples. For nonzero x, allowed y are 0,x and six distinct ratios.
for(int x=1;x<16;x++){int mask=1|(1<<x);for(int s:{2,3,8,9,14,15})mask|=1<<M[x][s];allowed[x][0]=mask;}
for(int w=0;w<65536;w++){int a=w&15,b=(w>>4)&15,c=(w>>8)&15,d=w>>12;for(int z=0;z<16;z++)vals[w][z]=a^M[b][z]^M[c][pw[z][4]]^M[d][pw[z][5]];vals[w][16]=d;for(int j=0;j<17;j++)eqs[j][vals[w][j]][w/64]|=u64(1)<<(w%64);}
vector<int> seen(65536);vector<u16> reps;vector<int> sizes;for(int w=1;w<65536;w++)if(!seen[w]){reps.push_back(w);vector<u16> q{(u16)w};seen[w]=1;for(size_t k=0;k<q.size();k++)for(auto v:moves(q[k]))if(!seen[v]){seen[v]=1;q.push_back(v);}sizes.push_back(q.size());}
cout<<"orbits "<<reps.size()<<"\n";Counters all;for(int i=0;i<(int)reps.size();i++){int a=reps[i];array<int,17> im;im.fill(1);im=extend(im,a);Counters c;vector<int> b{a};dfs(b,im,c);cout<<"rep "<<a<<" size "<<sizes[i]<<" pairs "<<c.pairs<<" triples "<<c.triples<<" full3 "<<c.full3<<" quads "<<c.quads<<" full4 "<<c.full4<<"\n";all.pairs+=c.pairs;all.triples+=c.triples;all.full3+=c.full3;all.quads+=c.quads;all.full4+=c.full4;}
cout<<"TOTAL "<<all.pairs<<" "<<all.triples<<" "<<all.full3<<" "<<all.quads<<" "<<all.full4<<"\n";
}
