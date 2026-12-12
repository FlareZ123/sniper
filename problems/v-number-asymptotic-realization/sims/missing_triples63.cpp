// C++17 exhaustive facet-partition enumeration. Arguments h,c.
#include <bits/stdc++.h>
using namespace std; using U=unsigned;
int h,c,n,cap;U ALL,FM;vector<vector<int>> parts;vector<int> cost,sel;vector<vector<vector<U>>> pm;vector<vector<int>> mn;vector<pair<int,int>> pairs;vector<array<int,3>> triples;vector<U> e1,e2,e3;vector<U> chosen;vector<vector<int>> idx,closed;vector<vector<U>> commons;long long partn=0,pairn=0,triplen=0,pure=0;
int pop(U x){return __builtin_popcount(x);}int lsb(U x){return __builtin_ctz(x);}
void gp(vector<int>&a,int mx){if((int)a.size()==h){if(mx)parts.push_back(a);return;}for(int k=0;k<=mx+1;k++){a.push_back(k);gp(a,max(mx,k));a.pop_back();}}
bool face(U S){for(U e:e1)if((S&e)==e)return false;for(U e:e2)if((S&e)==e)return false;for(U e:e3)if((S&e)==e)return false;return true;}
bool purity(){
 vector<char> f(1u<<n);f[0]=1;for(U s=1;s<=ALL;s++){
  if(pop(s)>h+1)continue;
  f[s]=face(s);if(f[s]&&pop(s)==h+1)return false;
 }
 for(U s=0;s<=ALL;s++)if(f[s]&&pop(s)<h){bool ok=false;U t=ALL^s;while(t){U b=t&-t;t^=b;if(f[s|b]){ok=true;break;}}if(!ok)return false;}
 return true;
}
void tripdfs(int k,int used,const vector<int>&allow){
 if(used>cap)return;
 if(k==(int)triples.size()){
  triplen++;
  for(int x=0;x<c;x++)for(int y=x+1;y<c;y++)for(int z=y+1;z<c;z++)for(int w=z+1;w<c;w++){
   U Q=(1u<<(h+x))|(1u<<(h+y))|(1u<<(h+z))|(1u<<(h+w));int t=0;for(U e:e3)t+=(e&Q)==e;if(t==1)return;
  }
  if(!purity())return;pure++;
  cout<<"E ";for(U e:e1)cout<<e<<" ";for(U e:e2)cout<<e<<" ";for(U e:e3)cout<<e<<" ";cout<<"\n";
  return;
 }
 if(allow[k]&1)tripdfs(k+1,used,allow);
 if(allow[k]&2){U e=0;for(int x:triples[k])e|=1u<<(h+x);e3.push_back(e);tripdfs(k+1,used+1,allow);e3.pop_back();}
}
void finishpairs(int used){
 pairn++;
 vector<vector<U>> M(c,vector<U>(c));for(int k=0;k<(int)pairs.size();k++){auto[x,y]=pairs[k];M[x][y]=M[y][x]=chosen[k];}
 vector<int>allow;int min3=0;
 for(auto t:triples){auto[x,y,z]=t;int a=3;for(int i=0;i<h;i++){int b=((M[x][y]>>i)&1)+((M[x][z]>>i)&1)+((M[y][z]>>i)&1);if(b==0)a&=1;else if(b==1)a&=2;}if(!a)return;
  for(U S=1;S<=FM;S++)if(pop(S)==h-2 && !(S&(M[x][y]|M[x][z]|M[y][z]))){
   bool ok=true;for(int q:t){int i=lsb(S);for(int j=0;j<h;j++)if((S>>j&1)&&parts[sel[q]][j]!=parts[sel[q]][i]){ok=false;break;}if(!ok)break;}if(ok){a&=2;break;}
  }
  if(!a)return;min3+=a==2;allow.push_back(a);
 }
 if(used+min3>cap)return;tripdfs(0,used,allow);
}
void pairdfs(int k,int used,const vector<int>&suffix,int forced=0){
 if(used+suffix[k]+forced>cap)return;
 if(k==(int)pairs.size()){finishpairs(used);return;}
 auto[x,y]=pairs[k];for(U m:pm[sel[x]][sel[y]]){
  if(used+pop(m)+suffix[k+1]+forced>cap)continue;
  chosen[k]=m;int plus=0;bool ok=true;
  for(int t:closed[k]){auto[a,b,d]=triples[t];U u=chosen[idx[a][b]],v=chosen[idx[a][d]],w=chosen[idx[b][d]];U zero=FM&~(u|v|w),one=(u^v^w)&~(u&v&w);if(zero&&one){ok=false;break;}
   for(U S:commons[t])if((zero&S)==S){ok=false;break;}if(!ok)break;
   plus+=bool(one);
  }
  if(!ok||used+pop(m)+suffix[k+1]+forced+plus>cap)continue;
  int z=e2.size();for(int i=0;i<h;i++)if(m>>i&1)e2.push_back((1u<<i)|(1u<<(h+x))|(1u<<(h+y)));
  pairdfs(k+1,used+pop(m),suffix,forced+plus);e2.resize(z);
 }
}
void partdfs(int k,int start,int used,int one){
 if(used+(c-k)*(h-1)>cap)return;
 if(k==c){partn++;e1.clear();for(int x=0;x<c;x++)for(int i=0;i<h;i++)for(int j=i+1;j<h;j++)if(parts[sel[x]][i]!=parts[sel[x]][j])e1.push_back((1u<<i)|(1u<<j)|(1u<<(h+x)));
  vector<int>suf(pairs.size()+1);for(int j=(int)pairs.size()-1;j>=0;j--){auto[x,y]=pairs[j];suf[j]=suf[j+1]+mn[sel[x]][sel[y]];}commons.assign(triples.size(),{});for(int t=0;t<(int)triples.size();t++){auto[a,b,d]=triples[t];for(U S=1;S<=FM;S++)if(pop(S)==h-2){int u=lsb(S);bool co=true;for(int v=0;v<h;v++)if(S>>v&1)co&=(parts[sel[a]][u]==parts[sel[a]][v]&&parts[sel[b]][u]==parts[sel[b]][v]&&parts[sel[d]][u]==parts[sel[d]][v]);if(co)commons[t].push_back(S);}}pairdfs(0,one,suf);return;}
 for(int j=start;j<(int)parts.size();j++){
  int x=used+cost[j];for(int i=0;i<k;i++)x+=mn[sel[i]][j];if(x>cap)continue;
  sel[k]=j;partdfs(k+1,j,x,one+cost[j]);
 }
}
int main(int argc,char**argv){if(argc!=3)return 2;h=atoi(argv[1]);c=atoi(argv[2]);n=h+c;if(h<4||c<1||n>20)return 2;cap=c*(c+1)*(c+2)/6;ALL=(1u<<n)-1;FM=(1u<<h)-1;
 vector<int> a{0};gp(a,0);sort(parts.begin(),parts.end(),[](auto&p,auto&q){auto co=[](auto&x){int r=0;for(int i=0;i<(int)x.size();i++)for(int j=i+1;j<(int)x.size();j++)r+=x[i]!=x[j];return r;};return make_pair(co(p),p)<make_pair(co(q),q);});int N=parts.size();cost.resize(N);sel.resize(c);pm.resize(N,vector<vector<U>>(N));mn.resize(N,vector<int>(N,h+1));
 for(int i=0;i<N;i++)for(int x=0;x<h;x++)for(int y=x+1;y<h;y++)cost[i]+=parts[i][x]!=parts[i][y];
 for(int i=0;i<N;i++)for(int j=i;j<N;j++){
  for(U m=0;m<=FM;m++){
   bool ok=true;for(int x=0;x<h&&ok;x++)for(int y=x+1;y<h;y++)if((parts[i][x]!=parts[i][y])+(parts[j][x]!=parts[j][y])+((m>>x)&1)+((m>>y)&1)==1){ok=false;break;}if(!ok)continue;
   for(int z=0;z<h&&ok;z++){U S=FM^(1u<<z);if(S&m)continue;int u=lsb(S);bool co=true;for(int v=0;v<h;v++)if(S>>v&1)co&=(parts[i][u]==parts[i][v]&&parts[j][u]==parts[j][v]);if(co)ok=false;}
   if(ok){pm[i][j].push_back(m);mn[i][j]=min(mn[i][j],pop(m));}
  }
  pm[j][i]=pm[i][j];mn[j][i]=mn[i][j];
 }
 for(int i=0;i<c;i++)for(int j=i+1;j<c;j++){pairs.emplace_back(i,j);for(int k=j+1;k<c;k++)triples.push_back({i,j,k});}chosen.resize(pairs.size());idx.assign(c,vector<int>(c));for(int k=0;k<(int)pairs.size();k++){auto[x,y]=pairs[k];idx[x][y]=idx[y][x]=k;}closed.resize(pairs.size());for(int t=0;t<(int)triples.size();t++){auto[x,y,z]=triples[t];closed[max({idx[x][y],idx[x][z],idx[y][z]})].push_back(t);}
 partdfs(0,0,0,0);cout<<"h="<<h<<" c="<<c<<" cap="<<cap<<" partitions="<<partn<<" pairs="<<pairn<<" triples="<<triplen<<" pure="<<pure<<endl;
}
