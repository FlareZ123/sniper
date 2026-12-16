#define main fiber11_main
#include "fiber11.cpp"
#undef main
#include <sstream>
#include <cstring>
using P=vector<uint8_t>;
vector<int> mons[17];int pos[17][625],nxt[17][625][4];
int submul[5][5][5];
struct Basis{int n;bool ok=true;vector<P> piv;int rank=0;Basis(int n):n(n),piv(n){};bool add(P v){assert(v.size()==size_t(n+1));for(int i=0;i<n;i++)if(v[i]){if(piv[i].empty()){int a=inv[v[i]];for(int j=i;j<=n;j++)v[j]=v[j]*a%5;piv[i]=move(v);rank++;return true;}int a=v[i];auto& r=piv[i];for(int j=i;j<=n;j++)v[j]=submul[a][v[j]][r[j]];}if(v[n])ok=false;return ok;}bool merge(const Basis& b){if(!b.ok)return false;for(auto&r:b.piv)if(!r.empty()&&!add(r))return false;return true;}};
P mul(P p,int d,int v){P q(mons[d+1].size()+1);auto a=vs[v];for(int i=0;i<(int)mons[d].size();i++)if(p[i])for(int j=0;j<4;j++)if(a[j]&&nxt[d][i][j]>=0){int k=nxt[d][i][j];q[k]=(q[k]+a[j]*p[i])%5;}q.back()=p.back();return q;}
void prodrec(E&e,int i,int d,int goal,P p,Basis &b){if(!b.ok)return;if(d==goal){b.add(move(p));return;}if(i==(int)e.size())return;int rem=0;for(int j=i;j<(int)e.size();j++)rem+=e[j].second;if(d+rem<goal)return;auto[v,k]=e[i];for(int t=0;t<=min(k,goal-d);t++){prodrec(e,i+1,d+t,goal,p,b);if(t<min(k,goal-d))p=mul(p,d+t,v);}}
Basis product(E&e,int goal){Basis b(mons[goal].size());P p={1,1};prodrec(e,0,0,goal,p,b);return b;}
Basis append(const Basis& b,int d,vector<int> a){Basis c(mons[d+a.size()].size());for(auto&r:b.piv)if(!r.empty()){auto p=r;int k=d;for(int v:a)p=mul(p,k++,v);if(!c.add(move(p)))break;}return c;}
vector<int> anchors(E&e,int lambda){vector<int>w;for(int f:fs){int n=0;for(auto[v,k]:e)n+=k*(dotp[f][v]!=0);w.push_back(n);}vector<int> a;for(int v=1;v<625;v++)if(dotp[lambda][v]==1){bool ok=true;for(auto[x,k]:e)if(!adaptive(w,lambda,x,v)){ok=false;break;}if(ok)a.push_back(v);}return a;}
int main(){for(int n=0;n<N;n++){int a=n;for(int i=0;i<4;i++){vs[n][i]=a%5;a/=5;}int d=0;for(int x:vs[n])d+=x;pos[d][n]=mons[d].size();mons[d].push_back(n);}for(int a=0;a<N;a++)for(int b=0;b<N;b++)dotp[a][b]=dot(vs[a],vs[b]);for(int i=1;i<N;i++)if(norm(vs[i])==i)fs.push_back(i);for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)submul[a][b][c]=(b+25-a*c)%5;for(int d=0;d<16;d++)for(int i=0;i<(int)mons[d].size();i++)for(int j=0;j<4;j++){int n=mons[d][i];nxt[d][i][j]=vs[n][j]==4?-1:pos[d+1][n+(j==0?1:j==1?5:j==2?25:125)];}
 ifstream in("fiber11_canonical.txt");ofstream out("row11_survivors.txt");string line;int num=0,localbad=0,norow=0,surv=0;uint64_t triples=0,goodtrip=0;while(getline(in,line)){istringstream ss(line);int r;ss>>r;if(r!=4)continue;E e;string s;while(ss>>s){int p=s.find(':');e.push_back({stoi(s.substr(0,p)),stoi(s.substr(p+1))});}num++;Basis b5=product(e,5),b6=product(e,6);if(!b5.ok||!b6.ok){localbad++;continue;}
 auto av=anchors(e,156);vector<Basis> b5a,b6a;vector<int>a;for(int v:av){Basis t=append(b5,5,{v});if(!t.merge(b6))continue;a.push_back(v);b5a.push_back(move(t));}
 int k=a.size();vector<vector<Basis>> pairs;for(int i=0;i<k;i++){pairs.emplace_back();for(int j=0;j<=i;j++){Basis b=append(b6,6,{a[i],a[j]});pairs.back().push_back(move(b));}}
 vector<array<int,3>> good;for(int i=0;i<k;i++)for(int j=0;j<=i;j++){if(!pairs[i][j].ok)continue;for(int h=0;h<=j;h++){if(!pairs[i][h].ok||!pairs[j][h].ok)continue;triples++;Basis b=pairs[i][j];if(!b.merge(pairs[i][h])||!b.merge(pairs[j][h]))continue;Basis c=append(b5a[i],6,{a[j],a[h]});if(!b.merge(c))continue;good.push_back({a[i],a[j],a[h]});goodtrip++;}}
 if(good.empty()){norow++;continue;}surv++;out<<line<<" ;";for(auto t:good)out<<" "<<t[0]<<","<<t[1]<<","<<t[2];out<<"\n";out.flush();if(num%20==0)cerr<<num<<" "<<localbad<<" "<<norow<<" "<<surv<<" "<<triples<<" "<<goodtrip<<"\n";
 }cerr<<"DONE "<<num<<" localbad "<<localbad<<" norow "<<norow<<" surv "<<surv<<" triples "<<triples<<" good "<<goodtrip<<"\n";
}
