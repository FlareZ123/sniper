// Formal-factor relaxation: eliminate e3,e4 simultaneously, then the quadratic e2 system.
// This includes the affine solver's exact arithmetic and input format, not its target search.
#define main affine32_reference_main
#include "Affine32.cpp"
#undef main

struct QSearch:Search {
 array<int,12> ys{};
 void witness(const Poly&P,const vector<Poly>&b3,const vector<Poly>&b4,const vector<int>&e2,const array<int,125>&m0,V m1,int m2){
  int n=act.size();vector<Poly> cols;for(int j=0;j<n;j++)if(counts[act[j]]>=3)cols.push_back(b3[j]);for(int j=0;j<n;j++)if(counts[act[j]]>=4)cols.push_back(b4[j]);int k=cols.size();
  array<int,625>M{};copy(m0.begin(),m0.end(),M.begin());for(int j=0;j<3;j++)M[125+p5[j]]=m1[j];M[250]=m2;
  vector<vector<int>> piv(k);vector<int> used;
  for(int mask:kernel){V v{};for(int g=0;g<12;g++)v=plusv(v,ex[ys[g]],3*(1-2*(mask>>g&1)));Row r{};
   for(int i=0;i<20;i++){int b=624-mons[13][i],z=1;for(int j=0;j<4;j++)for(int t=1;t<=ex[b][j];t++)z=md(z*v[j]*inv[t]);for(int j=0;j<4;j++)if(covidx[i][j]>=0)z=md(z+4*v[j]*M[covidx[i][j]]);r[i]=z;}r[24]=mask==0?1:mask==4095?4:0;
   vector<int>a;for(const Poly&w:cols)a.push_back(dot(r,w));a.push_back(md(r[24]-dot(r,P)));bool inserted=false;
   for(int j=0;j<k;j++)if(a[j]){if(piv[j].empty()){int c=inv[a[j]];for(int&x:a)x=md(x*c);piv[j]=a;used.push_back(mask);inserted=true;break;}int c=a[j];for(int h=j;h<=k;h++)a[h]=md(a[h]-c*piv[j][h]);}
   if(!inserted&&a[k]){used.push_back(mask);cerr<<"WITNESS "<<id;for(int y:ys)cerr<<" "<<y;cerr<<" "<<n;for(int j=0;j<n;j++)cerr<<" "<<enc(g[act[j]].u)<<" "<<counts[act[j]]<<" "<<code[j]%5<<" "<<e2[j];cerr<<" "<<m2<<" "<<used.size();for(int m:used)cerr<<" "<<m;cerr<<"\n";return;}
  }assert(false&&"literal high-coefficient system must be inconsistent");
 }

 struct Cross {int i,j;Poly w;};
 struct QStats {U momentPass=0,linear2=0,quad2=0;} qs;
 void test(){
  st.profiles++;act.clear();for(int j=0;j<(int)g.size();j++)if(counts[j])act.push_back(j);int n=act.size();for(int k=1;k<=4;k++){terms[k].clear();W[k].assign(n,Poly{});basis[k]=Basis{};}vector<int>r(n);build(0,0,0,{1},r);for(int k=1;k<=4;k++)sp[k]=basis[k].rows();
  Projected free(eq,sp,true);Poly zero{};if(!free.holds(0,zero))return;st.profilesPass++;auto L1=system(free,1,true);code.assign(n,0);array<int,125> m0{};for(int h:act)for(int i=0;i<3;i++)for(int j=0;j<3;j++){int m=p5[i]+p5[j];m0[m]=md(m0[m]+counts[h]*g[h].u[i]*g[h].u[j]);}
  vector<int> mask2(n);for(int j=0;j<n;j++)mask2[j]=(counts[act[j]]>=2?31:1);
  map<int,unique_ptr<Projected>> cache;
  step(free,*L1,1,zero,S[3],[&](const Poly&p1){
   V m1{};int squares=0;for(int j=0;j<n;j++){int e=code[j]%5;squares=md(squares+e*e);m1=plusv(m1,g[act[j]].u,2*e);}assert(m1[3]==0);
   Poly p0=p1;auto b2=W[2],b3=W[3],b4=W[4];vector<Cross> cross;
   for(int k=2;k<=4;k++)for(const Term&t:terms[k]){int factor=1,i=-1,j=-1;for(int h=0;h<n;h++)if(t.r[h]==1)factor=md(factor*(code[h]%5));else if(t.r[h]>=2){if(i==-1)i=h;else{assert(j==-1);j=h;}}if(!factor)continue;if(i==-1)addpoly(p0,t.w,factor);else if(j==-1){assert(t.r[i]==2||t.r[i]==3);addpoly(t.r[i]==2?b2[i]:b3[i],t.w,factor);}else{assert(k==4&&t.r[i]==2&&t.r[j]==2&&factor==1);cross.push_back({i,j,t.w});}}
   for(int m2=0;m2<5;m2++){int key=enc(m1)+125*m2;auto&ptr=cache[key];if(!ptr){array<int,625>M{};copy(m0.begin(),m0.end(),M.begin());for(int j=0;j<3;j++)M[125+p5[j]]=m1[j];M[250]=m2;
      vector<Row>e=eq;for(Row&row:e){for(int i=0;i<20;i++)for(int j=0;j<4;j++)if(covidx[i][j]>=0)row[i]=md(row[i]+4*row[20+j]*M[covidx[i][j]]);for(int j=20;j<24;j++)row[j]=0;}
      ptr=make_unique<Projected>(move(e),sp,false);st.moments++;}
    if(!ptr->holds(1,p1))continue;
    qs.momentPass++;
    auto rows=ptr->eq[4];
    // All e_3,e_4 appear linearly with coefficients fixed by e_1.
    for(int j=0;j<n;j++)if(counts[act[j]]>=4)eliminate(rows,[&](const Row&x){return dot(x,b4[j]);});
    for(int j=0;j<n;j++)if(counts[act[j]]>=3)eliminate(rows,[&](const Row&x){return dot(x,b3[j]);});
    // Relax the e_2i*e_2j monomials to independent variables, project again.
    auto linRows=rows;for(auto&c:cross)eliminate(linRows,[&](const Row&x){return dot(x,c.w);});
    M A;vector<int>b;for(const Row&row:linRows){vector<int>v;for(auto&w:b2)v.push_back(dot(row,w));A.push_back(move(v));b.push_back(md(row[24]-dot(row,p0)));}A.push_back(vector<int>(n,1));b.push_back(md(3*(squares-m2)));
    Lin(A,n).solve(b,mask2,[&](const vector<int>&e2){qs.linear2++;Poly P=p0;for(int j=0;j<n;j++)addpoly(P,b2[j],e2[j]);for(auto&c:cross)addpoly(P,c.w,md(e2[c.i]*e2[c.j]));for(const Row&row:rows)if(dot(row,P)!=row[24]){if(getenv("SNIPER_WITNESSES"))witness(P,b3,b4,e2,m0,m1,m2);return;}qs.quad2++;st.survivors++;found=true;});
   }
  });
 }
 void rec(int j,int n,int s,int headroom){if(headroom<0||!reach[j][n][s])return;if(j==(int)g.size()){assert(n==0&&s==0);test();return;}for(int k=0;k<=min(n,g[j].cap);k++)if(g[j].possible[k]){counts[j]=k;int w=enc(plusv(dec(s),g[j].u,-k));rec(j+1,n-k,w,headroom-max(0,k-4));}}
 void run(){int k=g.size();counts.resize(k);reach.resize(k+1);reach[k][0][0]=1;for(int j=k-1;j>=0;j--)for(int n=0;n<=13;n++)for(int s=0;s<125;s++)if(reach[j+1][n][s])for(int c=0;c<=min(13-n,g[j].cap);c++)if(g[j].possible[c])reach[j][n+c][enc(plusv(dec(s),g[j].u,c))]=1;rec(0,13,enc(S)%125,4);}
};
int main(int argc,char**argv){setup();assert(argc>=3);ifstream f(argv[1]),d(argv[2]);assert(f&&d);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):522,group_limit=argc>5?atoi(argv[5]):8;assert(group_limit>=0&&group_limit<=125);set<int> selected;if(argc>6){ifstream ids(argv[6]);assert(ids);for(int i;ids>>i;)selected.insert(i);assert(!selected.empty());}string a,b;Stats total;QSearch::QStats qtotal;int id=0,bad=0,used=0;while(getline(f,a)){assert(getline(d,b));int i=id++;if(i<start||i>=end||(!selected.empty()&&!selected.count(i)))continue;istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&v:y)x>>v;int j,S,n;z>>j>>S>>n;assert(j==i);for(int k=0,w;k<n;k++)z>>w;z>>n;vector<int>D;for(int k=0,v,m;k<n;k++){z>>v>>m;assert(v>0&&v<625&&m>0);D.push_back(v);}assert(z);int dir=1,best=126;for(int l=1;l<625;l++)if(norm(l)==l){set<int> u;for(int v:D)u.insert(project(v,l)%125);if((int)u.size()<best){best=u.size();dir=l;}}if(best>group_limit){cout<<i<<" SKIP "<<best<<endl;continue;}QSearch c;c.id=i;c.S=dec(project(S,dir));for(int&v:y)v=project(v,dir);c.eq=moments(y);c.ys=y;map<int,set<int>> G;for(int v:D){int w=project(v,dir);G[w%125].insert(w/125);}for(auto&[u,l]:G){Group g;g.u=dec(u);g.lifts.assign(l.begin(),l.end());g.cap=(u==0||l.size()==1)?4:8;assert(g.cap<=4*(int)l.size());for(int n=0;n<=g.cap;n++){g.possible[n]=true;g.mask[n][0][0]=(n?31:1);}c.g.push_back(move(g));}c.run();total.merge(c.st);qtotal.momentPass+=c.qs.momentPass;qtotal.linear2+=c.qs.linear2;qtotal.quad2+=c.qs.quad2;used++;bad+=c.found;cout<<i<<" "<<D.size()<<" "<<dir<<" "<<best<<" "<<c.eq.size()<<" "<<c.st.profiles<<" "<<c.st.terms<<" "<<c.st.profilesPass<<" "<<c.st.moments<<" "<<c.st.stage[0]<<" "<<c.qs.momentPass<<" "<<c.qs.linear2<<" "<<c.qs.quad2<<" "<<c.found<<endl;}
 assert(!getline(d,b)&&id==522);cerr<<"CASES "<<used<<" SURVIVORS "<<bad<<" TOTAL "<<total.profiles<<" "<<total.terms<<" "<<total.profilesPass<<" "<<total.moments<<" "<<total.stage[0]<<" "<<qtotal.momentPass<<" "<<qtotal.linear2<<" "<<qtotal.quad2<<"\n";return bad?1:0;}
