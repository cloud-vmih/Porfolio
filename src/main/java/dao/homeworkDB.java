package dao;

import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.NoResultException;
import javax.persistence.TypedQuery;

import model.HomeWork;

public class homeworkDB {

    public static void insert(HomeWork homework) {
        EntityManager entity = DBUtil.getEmFactory().createEntityManager();
        EntityTransaction trans = entity.getTransaction();
        trans.begin();
        try {
            entity.persist(homework);
            trans.commit();
        } catch (Exception ex) {
            System.out.println("Lỗi khi thêm bài tập: " + ex.getMessage());
            trans.rollback();
        }
        finally {
            entity.close();
        }
    }
    public static void update(HomeWork homework) {
        EntityManager entity = DBUtil.getEmFactory().createEntityManager();
        EntityTransaction trans = entity.getTransaction();
        trans.begin();
        try {
            entity.merge(homework);
            trans.commit();
        } catch (Exception ex) {
            System.out.println("Lỗi khi sửa bài tập: " + ex.getMessage());
            trans.rollback();
        }
        finally {
            entity.close();
        }
    }
    public static void delete(String url) {
        EntityManager entity = DBUtil.getEmFactory().createEntityManager();
        EntityTransaction trans = entity.getTransaction();
        trans.begin();
        try {
            HomeWork hw = entity.find(HomeWork.class, url); // lấy managed entity
            if (hw != null) {
                entity.remove(hw);
            }
            trans.commit();
        }
        catch (Exception ex) {
            System.out.println("Lỗi khi xóa bài tập: " + ex.getMessage());
            trans.rollback();
        }
        finally {
            entity.close();
        }
    }
    public static HomeWork find(String url) {
        EntityManager entity = DBUtil.getEmFactory().createEntityManager();
        String query = "SELECT h FROM HomeWork h WHERE h.url = :url";
        TypedQuery<HomeWork> query1 = entity.createQuery(query, HomeWork.class);
        query1.setParameter("url", url);
        try {
            HomeWork homework = query1.getSingleResult();
            return homework;
        } catch (NoResultException ex) {
            return null;
        }
        finally {
            entity.close();
        }

    }
    public static boolean hwExist(String url) {
        HomeWork homework = find(url);
        return homework != null;
    }
    public static List<HomeWork> findAll() {
        EntityManager entity = DBUtil.getEmFactory().createEntityManager();
        String query = "SELECT h FROM HomeWork h";
        TypedQuery<HomeWork> query1 = entity.createQuery(query, HomeWork.class);

        List<HomeWork> homeWorks = null;
        try {
            homeWorks = query1.getResultList();
            if (homeWorks == null || homeWorks.isEmpty()) {
                homeWorks = null;
            }
        }
        finally {
            entity.close();
        }
        return homeWorks;
    }
}
