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
 ifstream in("row11_survivors.txt");ofstream out("divisor11_survivors.txt");string line;int num=0;uint64_t tnum=0,empty=0,rankbad=0,remain=0,lambda0=0;while(getline(in,line)){int semi=line.find(';');istringstream ss(line.substr(0,semi));int r;ss>>r;E e;string s;while(ss>>s){int p=s.find(':');e.push_back({stoi(s.substr(0,p)),stoi(s.substr(p+1))});}num++;Basis b5=product(e,5),b6=product(e,6);assert(b5.ok&&b6.ok);istringstream st(line.substr(semi+1));while(st>>s){replace(s.begin(),s.end(),',',' ');istringstream at(s);int a,b,c;at>>a>>b>>c;tnum++;Basis B=append(b6,6,{a,b});assert(B.merge(append(b6,6,{a,c})));assert(B.merge(append(b6,6,{b,c})));assert(B.merge(append(b5,5,{a,b,c})));vector<int> good;Span S;for(int f:fs){Basis X=append(B,8,{f});if(X.ok){good.push_back(f);S.add(vs[f]);}}if(good.empty()){empty++;continue;}if(S.r*4<8){rankbad++;continue;}
 bool zero=true;for(int v:good)if(dotp[156][v])zero=false;if(zero)lambda0++;
 E sp;for(int i=0;i<4;i++)if(S.p[i][i])sp.push_back({enc(S.p[i]),4});Basis Q=product(sp,8);assert(Q.ok); Basis test(Q.rank);for(auto& row:B.piv)if(!row.empty()){P nr(Q.rank+1);int j=0;for(auto&q:Q.piv)if(!q.empty()){int z=0;for(int i=0;i<(int)mons[8].size();i++){int x=mons[8][i],y=624-x;z+=row[i]*q[pos[8][y]];}nr[j++]=z%5;}nr.back()=row.back();if(!test.add(move(nr)))break;}if(!test.ok){rankbad++;continue;}
 assert(e.size()==4);remain++;out<<line.substr(0,semi)<<" ; "<<a<<","<<b<<","<<c<<" rank="<<S.r<<" zero="<<zero<<" dirs=";for(int v:good)out<<v<<",";out<<"\n";out.flush();}
 cerr<<num<<" t="<<tnum<<" empty="<<empty<<" rankbad="<<rankbad<<" remain="<<remain<<" lambda0="<<lambda0<<"\n";}
 assert(tnum==1991&&empty==1100&&rankbad==434&&remain==457);
}
