// Enumerate binary 4x4 constant-rank-three 4-spaces with disjoint nonzero
// right and left kernels, and their invertible affine cosets.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using M=uint16_t;
int act(M a,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=(a>>(4*i))&15;return z;}
M mm(M a,M b){M z=0;for(int i=0;i<4;i++)z|=act(a,(b>>(4*i))&15)<<(4*i);return z;}
M tr(M a){M z=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)z|=((a>>(4*i+j))&1)<<(4*j+i);return z;}
M outer(int p,int l){M z=0;for(int j=0;j<4;j++)if(p>>j&1)z|=l<<(4*j);return z;}
int dot(int a,int b){return __builtin_parity(a&b);}
int rk[65536],kp[65536],kl[65536];M inv[65536];
vector<M> rank3;
vector<M> span(const vector<M>&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
M least(M a,const vector<M>&s){M c=a;for(M b:s)c=min(c,M(a^b));return c;}
struct G{M l,r; M operator()(M a)const{return mm(l,mm(a,r));}};
vector<G> group;
void init(){for(int m=0;m<65536;m++){unsigned im=0;for(int p=0;p<16;p++)im|=1u<<act(m,p);rk[m]=__builtin_ctz(__builtin_popcount(im));if(rk[m]==3){rank3.push_back(m);for(int p=1;p<16;p++){if(!act(m,p))kp[m]=p;if(!act(tr(m),p))kl[m]=p;}assert(kp[m]&&kl[m]);}if(rk[m]==4){for(int i=0;i<4;i++)for(int p=1;p<16;p++)if(act(m,p)==(1<<i))inv[m]|=p<<(4*i);}}
 const M A=0x0421;
 // U embedded as diag(U,1), and arbitrary upper right / lower left blocks.
 for(int u=0;u<4096;u++)if(!(u&0x888)){M U=u|0x8000;if(rk[U]!=4)continue;for(int a=0;a<8;a++)for(int b=0;b<8;b++){M L=U|(a<<12),R=inv[U];for(int i=0;i<3;i++)if(b>>i&1)R|=8<<(4*i);assert(mm(L,mm(A,R))==A);group.push_back({L,R});}}
 assert(group.size()==10752);}
// Existing span s is valid, including zero. Test new coset and right/left partition.
bool extend(const vector<M>&s,M a){int r=0,l=0;for(M b:s)if(b){r|=1<<kp[b];l|=1<<kl[b];}for(M b:s){M z=a^b;if(rk[z]!=3||(r>>kp[z]&1)||(l>>kl[z]&1))return false;r|=1<<kp[z];l|=1<<kl[z];}return true;}
vector<M> nullspace(vector<M> rows){M piv[16]={};for(M a:rows)for(int j=15;j>=0&&a;j--)if(a>>j&1){if(piv[j])a^=piv[j];else{piv[j]=a;break;}}vector<M> ret;for(int i=0;i<16;i++)if(!piv[i]){M a=1<<i;for(int j=0;j<16;j++)if(piv[j]&&dot(a,piv[j]))a^=1<<j;ret.push_back(a);}return ret;}
vector<M> constraints(const vector<M>&s){vector<M> rows;int usedp=0,usedl=0;for(M a:s)if(a){usedp|=1<<kp[a];usedl|=1<<kl[a];}for(int p=1;p<16;p++)if(!(usedp>>p&1)){int l0=0;for(int l=1;l<16;l++){bool ok=true;for(M a:s)if(dot(l,act(a,p))){ok=false;break;}if(ok){assert(!l0);l0=l;}}assert(l0);rows.push_back(outer(p,l0));}for(int l=1;l<16;l++)if(!(usedl>>l&1)){int p0=0;for(int p=1;p<16;p++){bool ok=true;for(M a:s)if(dot(l,act(a,p))){ok=false;break;}if(ok){assert(!p0);p0=p;}}assert(p0);rows.push_back(outer(p0,l));}return rows;}
int main(int argc,char** argv){bool direct=argc==2&&string(argv[1])=="--direct";assert(argc==1||direct);init();M A=0x0421;vector<M>s1{0,A};vector<bool>seenB(65536);long long directC=0,directD=0,directPass=0;long long Braw=0,Breps=0,Craw=0,Creps=0,Dtries=0,Dvalid=0,afftries=0,affvalid=0;map<int,long long> ndims;set<vector<M>> complete;for(M B:rank3){if(least(B,s1)!=B||!extend(s1,B))continue;Braw++;if(seenB[B])continue;Breps++;vector<G> stab;for(G g:group){M w=g(B);M c=least(w,s1);seenB[c]=true;if(c==B)stab.push_back(g);}assert(!stab.empty());vector<M>s2=span({A,B});vector<bool>seenC(65536);long long cc=0,dd=0;for(M C:rank3){if(least(C,s2)!=C||!extend(s2,C))continue;Craw++;if(direct){auto s3=span({A,B,C});directC++;for(M D:rank3){if(least(D,s3)!=D)continue;directD++;if(extend(s3,D))directPass++;}}if(seenC[C])continue;Creps++;cc++;for(G g:stab)seenC[least(g(C),s2)]=true;vector<M>s3=span({A,B,C});auto rows=constraints(s3);auto n=nullspace(rows);assert(n.size()>=3);ndims[n.size()]++;for(M D:span(n)){if(!D||least(D,s3)!=D)continue;Dtries++;if(!extend(s3,D))continue;Dvalid++;dd++;vector<M>s4=span({A,B,C,D});sort(s4.begin(),s4.end());if(!complete.insert(s4).second)continue;long long ac=0;for(int t=1;t<65536;t++){if(rk[t]!=4||least(t,s4)!=t)continue;afftries++;bool ok=true;for(M x:s4)if(rk[t^x]!=4){ok=false;break;}if(ok){affvalid++;ac++;cout<<"BOTTOM "<<A<<" "<<B<<" "<<C<<" "<<D<<" "<<t<<"\n";}}if(ac)cout<<"constant span with "<<ac<<" invertible cosets\n";} }cerr<<"B "<<B<<" stab "<<stab.size()<<" C reps "<<cc<<" D valid "<<dd<<"\n";}
cout<<"rank3 "<<rank3.size()<<" Braw "<<Braw<<" Breps "<<Breps<<" Craw "<<Craw<<" Creps "<<Creps<<" Dtries "<<Dtries<<" Dvalid "<<Dvalid<<" distinct normalized complete "<<complete.size()<<" afftries "<<afftries<<" affvalid "<<affvalid<<"\n";for(auto [k,v]:ndims)cout<<"nullspace dim "<<k<<" cases "<<v<<"\n";if(direct){cout<<"direct C "<<directC<<" D trials "<<directD<<" valid "<<directPass<<"\n";assert(directPass==Dvalid);}}
