// Exact six-arc count modulo the full affine automorphism group.
// Reuse the already audited field arithmetic and residual-quintic test.
#define main degree5_arc_resultant_main
#include "degree5_arc_resultant_agent51.cpp"
#undef main
struct AffineCount : Count {
 using Count::Count;
 using Pt=array<int,2>;
 Pt diff(Pt x,Pt y)const{return {B.sub(x[0],y[0]),B.sub(x[1],y[1])};}
 int area(Pt a,Pt b,Pt c)const{auto x=diff(b,a),y=diff(c,a);return minor(x[0],y[0],x[1],y[1]);}
 int code(Pt p)const{return p[0]*q+p[1];}
 // Canonical affine orbit of an unordered six-arc, with three anchors at
 // (0,0),(1,0),(0,1). Return stabilizer size (0 if noncanonical).
 int arc_stab(const array<Pt,6>&p)const{array<int,3>key{code(p[3]),code(p[4]),code(p[5])};int stab=0;
  for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(i!=j)for(int k=0;k<6;k++)if(k!=i&&k!=j){auto a=diff(p[j],p[i]),b=diff(p[k],p[i]);int d=B.inv[minor(a[0],b[0],a[1],b[1])];assert(d);array<int,3>v;int n=0;for(int l=0;l<6;l++)if(l!=i&&l!=j&&l!=k){auto c=diff(p[l],p[i]);int x=B.M[d][minor(c[0],b[0],c[1],b[1])],y=B.M[d][minor(a[0],c[0],a[1],c[1])];v[n++]=x*q+y;}sort(v.begin(),v.end());if(v<key)return 0;stab+=v==key;}
  assert(stab&&720%stab==0&&120%stab==0);return stab;}
 void run(){auto begin=chrono::steady_clock::now();vector<Pt> pts;for(int a=1;a<q;a++)for(int b=1;b<q;b++)if(B.A[a][b]!=1)pts.push_back({a,b});int n=pts.size();assert(n==q*q-3*q+3);array<Pt,6>p{Pt{0,0},Pt{1,0},Pt{0,1}};vector<vector<unsigned char>> ok(n,vector<unsigned char>(n));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){bool good=true;for(int k=0;k<3;k++)good&=area(p[k],pts[i],pts[j])!=0;ok[i][j]=good;}
  u64 arcs=0,arc_orbit_sum=0,classes=0,eligible_m=0,passed_m=0,tests=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(ok[i][j])for(int k=j+1;k<n;k++)if(ok[i][k]&&ok[j][k]&&area(pts[i],pts[j],pts[k])){arcs++;p[3]=pts[i];p[4]=pts[j];p[5]=pts[k];int a=arc_stab(p);if(!a)continue;classes++;arc_orbit_sum+=120/a;int weight=720/a;Mat X;for(int z=0;z<3;z++){auto [x,y]=p[3+z];X[0][z]=B.sub(1,B.A[x][y]);X[1][z]=x;X[2][z]=y;}assert(det(X)&&rows_ok(X[0],X[1])&&rows_ok(X[0],X[2])&&rows_ok(X[1],X[2]));
  for(int s=1;s<q;s++)for(int t=1;t<q;t++){array<int,3>cs{1,s,t},rs;Mat m;for(int x=0;x<3;x++){for(int y=0;y<3;y++)m[x][y]=B.M[X[x][y]][cs[y]];rs[x]=sum(m[x]);}if(!rs[0]||!rs[1]||!rs[2])continue;eligible_m+=weight;tests++;if(A.irreducible5(quintic(m,rs,cs)))passed_m+=weight;}
  }
  assert(arcs==arc_orbit_sum);assert((passed_m*5)%720==0);cout<<"q="<<q<<" unordered_normalized_arcs="<<arcs<<" affine_classes="<<classes<<" eligible="<<eligible_m<<" tests="<<tests<<" successful_matrices="<<passed_m<<" T0="<<passed_m/144<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++)AffineCount(stoi(argv[i])).run();}
