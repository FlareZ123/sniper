// Test necessary poor-plane geometry for each surviving octic mask.
#define main coupled_main
#include "coupled_crossing122.cpp"
#undef main
uint64_t code(const E&e){uint64_t a=0;for(int i=0;i<18;i++)a|=uint64_t(e[i])<<(3*i);return a;}
vector<uint64_t> allprofiles(int c){ifstream f("graphs"+to_string(c)+".txt");assert(f);string l;vector<uint64_t>a;set<E>seen;while(getline(f,l)){istringstream s(l);E e;for(auto&x:e){int v;s>>v;x=v;}if(!seen.insert(e).second)continue;for(auto&pi:perms)a.push_back(code(permute(e,pi)));}sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());return a;}
int chi(int a){assert(a%17);for(int i=1;i<17;i++)if(i*i%17==a%17)return 1;return -1;}
using P=array<int,3>;
int proj_dir(P q,P r){int i=0;while(!q[i])i++;int a=m(r[(i+1)%3]-r[i]*iv[q[i]]*q[(i+1)%3]);int b=m(r[(i+2)%3]-r[i]*iv[q[i]]*q[(i+2)%3]);assert(a||b);return a?m(b*iv[a]):17;}
int vchi(const E&e,int d){assert(e[d]);int v=1;for(int i=0;i<18;i++)if(!e[i])v=m(v*(d==17?1:i==17?-1:d-i));return chi(v);}
int main(){prep();auto p9=allprofiles(9),p10=allprofiles(10);cerr<<"transported "<<p9.size()<<' '<<p10.size()<<'\n';int k,o;array<int,8>S;Mask mask;long long stat[5][8]{};map<array<int,8>,int>remain[5];while(cin>>k){for(int&u:S)cin>>u;cin>>mask>>o;stat[k][0]++;array<P,14>U;for(int i=0;i<8;i++)U[i]={S[i]/17,S[i]%17,1};int ix=8;for(int d=0;d<18;d++)if(!(mask&(1u<<d)))U[ix++]=d==17?P{1,0,0}:P{m(-d),1,0};assert(ix==14);E e[14]{};int c[14]{},D[14][14]{};bool ok=true;int good=0;for(int i=0;i<14;i++){for(int j=0;j<14;j++)if(i!=j)e[i][D[i][j]=proj_dir(U[i],U[j])]++;for(int d:e[i]){c[i]+=d>0;if(d>5)ok=false;}if(c[i]==11)ok=false;if(c[i]>=12)good++;}if(!ok||good>1)continue;stat[k][1]++;int six=0;for(int i=0;i<14;i++)for(int j=i+1;j<14;j++)if(e[i][D[i][j]]==5)six++;if(six!=15)continue;stat[k][2]++;if(good){int g=find_if(c,c+14,[](int x){return x>=12;})-c;for(int i=0;i<14;i++)if(i!=g){int bad=0;for(int d=0;d<18;d++)bad+=e[i][d]-(d==D[i][g])>0;if(bad>8)ok=false;}}if(!ok)continue;stat[k][3]++;for(int i=0;i<14;i++)if(c[i]==9||c[i]==10){auto&a=c[i]==9?p9:p10;if(!binary_search(a.begin(),a.end(),code(e[i])))ok=false;}if(!ok)continue;stat[k][4]++;
 int sigma[14]{};for(int i=0;i<14;i++)if(c[i]==10){for(int d=0;d<18;d++)if(e[i][d]>1){int s=vchi(e[i],d);if(sigma[i]&&sigma[i]!=s)ok=false;sigma[i]=s;}assert(sigma[i]);}if(!ok)continue;stat[k][5]++;
 for(int i=0;i<14;i++)if(c[i]==10)for(int j=i+1;j<14;j++)if(c[j]==10&&e[i][D[i][j]]==1)if(sigma[i]*vchi(e[i],D[i][j])!=sigma[j]*vchi(e[j],D[j][i]))ok=false;if(!ok)continue;stat[k][6]++;
 remain[k][S]++;cout<<k;for(int p:S)cout<<' '<<p;cout<<' '<<mask<<' '<<o<<" c";for(int x:c)cout<<' '<<x;cout<<'\n';}
 for(int k=0;k<5;k++){cerr<<k;for(long long s:stat[k])cerr<<' '<<s;cerr<<" shapes="<<remain[k].size()<<'\n';}}
